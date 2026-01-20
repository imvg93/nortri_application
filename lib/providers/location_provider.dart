import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../utils/constants.dart';

class LocationProvider with ChangeNotifier {
  Position? _currentPosition;
  String? _currentAddress;
  bool _isLoading = false;
  String? _error;
  StreamSubscription<Position>? _positionStream;
  bool _isTrackingEnabled = false;

  Position? get currentPosition => _currentPosition;
  String? get currentAddress => _currentAddress;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isTrackingEnabled => _isTrackingEnabled;
  bool get hasValidLocation => _currentPosition != null;

  // Request location permissions
  Future<bool> requestPermission() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _error = ErrorMessages.locationPermissionDenied;
          notifyListeners();
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _error = 'Location permissions are permanently denied. Please enable them in settings.';
        notifyListeners();
        return false;
      }

      return true;
    } catch (e) {
      _error = 'Error requesting location permission: $e';
      notifyListeners();
      return false;
    }
  }

  // Check if location services are enabled
  Future<bool> checkLocationServices() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        _error = ErrorMessages.locationServicesDisabled;
        notifyListeners();
        return false;
      }

      return true;
    } catch (e) {
      _error = 'Error checking location services: $e';
      notifyListeners();
      return false;
    }
  }

  // Get current location once
  Future<bool> getCurrentLocation() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check permissions and services
      if (!await requestPermission() || !await checkLocationServices()) {
        _isLoading = false;
        return false;
      }

      // Get current position
      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      // Get address from coordinates
      await _updateAddressFromPosition();

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Error getting location: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Start location tracking
  Future<bool> startLocationTracking() async {
    try {
      if (!await requestPermission() || !await checkLocationServices()) {
        return false;
      }

      const LocationSettings locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update when moved 10 meters
        timeLimit: Duration(seconds: 10),
      );

      _positionStream = Geolocator.getPositionStream(
        locationSettings: locationSettings,
      ).listen(
        (Position position) {
          _currentPosition = position;
          _updateAddressFromPosition();
          notifyListeners();
        },
        onError: (error) {
          _error = 'Location tracking error: $error';
          notifyListeners();
        },
      );

      _isTrackingEnabled = true;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Error starting location tracking: $e';
      notifyListeners();
      return false;
    }
  }

  // Stop location tracking
  void stopLocationTracking() {
    _positionStream?.cancel();
    _positionStream = null;
    _isTrackingEnabled = false;
    notifyListeners();
  }

  // Update address from current position
  Future<void> _updateAddressFromPosition() async {
    if (_currentPosition == null) return;

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        _currentAddress = '${place.locality}, ${place.administrativeArea}, ${place.country}';
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error getting address: $e');
      }
      _currentAddress = 'Address unavailable';
    }
  }

  // Calculate distance between two points (in meters)
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  // Check if current location is within radius of a point
  bool isWithinRadius(double targetLat, double targetLon, double radiusInMeters) {
    if (_currentPosition == null) return false;

    double distance = calculateDistance(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      targetLat,
      targetLon,
    );

    return distance <= radiusInMeters;
  }

  // Get location for instant jobs (within configured radius)
  bool isWithinInstantJobRadius(double jobLat, double jobLon) {
    return isWithinRadius(jobLat, jobLon, LocationConfig.instantJobRadius);
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    stopLocationTracking();
    super.dispose();
  }
}
