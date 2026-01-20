import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  SharedPreferences? _prefs;

  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _token != null && _user != null;

  // Initialize auth state from storage
  Future<void> initializeAuth() async {
    try {
      _prefs = await SharedPreferences.getInstance();

      // Try secure storage first, fallback to shared preferences
      String? storedToken;
      String? storedUser;

      try {
        storedToken = await _secureStorage.read(key: StorageKeys.token);
        storedUser = await _secureStorage.read(key: StorageKeys.user);
      } catch (e) {
        // Fallback to shared preferences
        storedToken = _prefs?.getString(StorageKeys.token);
        storedUser = _prefs?.getString(StorageKeys.user);
      }

      if (storedToken != null && storedUser != null) {
        _token = storedToken;
        _user = User.fromJson(json.decode(storedUser));
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error initializing auth: $e');
      }
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl${ApiEndpoints.login}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _token = data['token'];
        _user = User.fromJson(data['user']);

        // Store in secure storage with fallback
        try {
          await _secureStorage.write(key: StorageKeys.token, value: _token);
          await _secureStorage.write(
            key: StorageKeys.user,
            value: json.encode(_user!.toJson()),
          );
        } catch (e) {
          // Fallback to shared preferences
          await _prefs?.setString(StorageKeys.token, _token!);
          await _prefs?.setString(StorageKeys.user, json.encode(_user!.toJson()));
        }

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        final errorData = json.decode(response.body);
        _error = errorData['message'] ?? 'Login failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = ErrorMessages.networkError;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Register
  Future<bool> register({
    required String email,
    required String password,
    required String role,
    required String userType,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl${ApiEndpoints.register}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email,
          'password': password,
          'role': role,
          'userType': userType,
        }),
      );

      if (response.statusCode == 201) {
        final data = json.decode(response.body);
        _token = data['token'];
        _user = User.fromJson(data['user']);

        // Store in secure storage with fallback
        try {
          await _secureStorage.write(key: StorageKeys.token, value: _token);
          await _secureStorage.write(
            key: StorageKeys.user,
            value: json.encode(_user!.toJson()),
          );
        } catch (e) {
          // Fallback to shared preferences
          await _prefs?.setString(StorageKeys.token, _token!);
          await _prefs?.setString(StorageKeys.user, json.encode(_user!.toJson()));
        }

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        final errorData = json.decode(response.body);
        _error = errorData['message'] ?? 'Registration failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = ErrorMessages.networkError;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      if (_token != null) {
        await http.post(
          Uri.parse('$baseUrl${ApiEndpoints.logout}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $_token',
          },
        );
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error during logout: $e');
      }
    }

    // Clear local storage with fallback
    try {
      await _secureStorage.delete(key: StorageKeys.token);
      await _secureStorage.delete(key: StorageKeys.user);
      await _secureStorage.delete(key: StorageKeys.refreshToken);
    } catch (e) {
      // Fallback to shared preferences
      await _prefs?.remove(StorageKeys.token);
      await _prefs?.remove(StorageKeys.user);
      await _prefs?.remove(StorageKeys.refreshToken);
    }

    _user = null;
    _token = null;
    _error = null;
    notifyListeners();
  }

  // Update profile
  Future<bool> updateProfile(Map<String, dynamic> profileData) async {
    if (_token == null) return false;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.put(
        Uri.parse('$baseUrl${ApiEndpoints.updateProfile}'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: json.encode(profileData),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _user = User.fromJson(data['user']);

        // Update stored user data with fallback
        try {
          await _secureStorage.write(
            key: StorageKeys.user,
            value: json.encode(_user!.toJson()),
          );
        } catch (e) {
          // Fallback to shared preferences
          await _prefs?.setString(StorageKeys.user, json.encode(_user!.toJson()));
        }

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        final errorData = json.decode(response.body);
        _error = errorData['message'] ?? 'Profile update failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = ErrorMessages.networkError;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Refresh token
  Future<bool> refreshToken() async {
    try {
      String? refreshToken;
      try {
        refreshToken = await _secureStorage.read(key: StorageKeys.refreshToken);
      } catch (e) {
        refreshToken = _prefs?.getString(StorageKeys.refreshToken);
      }

      if (refreshToken == null) return false;

      final response = await http.post(
        Uri.parse('$baseUrl${ApiEndpoints.refreshToken}'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'refreshToken': refreshToken}),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _token = data['token'];

        try {
          await _secureStorage.write(key: StorageKeys.token, value: _token);
        } catch (e) {
          await _prefs?.setString(StorageKeys.token, _token!);
        }

        notifyListeners();
        return true;
      } else {
        await logout(); // Token refresh failed, logout user
        return false;
      }
    } catch (e) {
      await logout();
      return false;
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
