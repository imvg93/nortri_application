import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../utils/constants.dart';
import '../routes.dart';
import 'auth_provider.dart';

class InstantJobPing {
  final String jobId;
  final String employerId;
  final String employerName;
  final String jobTitle;
  final String jobDescription;
  final double pay;
  final String location;
  final double latitude;
  final double longitude;
  final DateTime expiresAt;
  final int waveNumber;
  final int totalWaves;

  InstantJobPing({
    required this.jobId,
    required this.employerId,
    required this.employerName,
    required this.jobTitle,
    required this.jobDescription,
    required this.pay,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.expiresAt,
    required this.waveNumber,
    required this.totalWaves,
  });

  factory InstantJobPing.fromJson(Map<String, dynamic> json) {
    return InstantJobPing(
      jobId: json['jobId'],
      employerId: json['employerId'],
      employerName: json['employerName'] ?? 'Unknown Employer',
      jobTitle: json['jobTitle'] ?? 'Instant Job',
      jobDescription: json['jobDescription'] ?? '',
      pay: (json['pay'] ?? 0).toDouble(),
      location: json['location'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      expiresAt: DateTime.parse(json['expiresAt']),
      waveNumber: json['waveNumber'] ?? 1,
      totalWaves: json['totalWaves'] ?? 3,
    );
  }
}

class SocketProvider with ChangeNotifier {
  io.Socket? _socket;
  bool _isConnected = false;
  InstantJobPing? _currentInstantJobPing;
  Timer? _acceptanceTimer;
  int _timeRemaining = 0;
  String? _connectionError;
  BuildContext? _currentContext;

  bool get isConnected => _isConnected;
  InstantJobPing? get currentInstantJobPing => _currentInstantJobPing;
  int get timeRemaining => _timeRemaining;
  String? get connectionError => _connectionError;
  bool get hasActiveInstantJobPing => _currentInstantJobPing != null;

  void setContext(BuildContext context) {
    _currentContext = context;
  }

  void initialize(AuthProvider authProvider) {
    if (_socket != null) return;

    try {
      _socket = io.io(
        socketUrl,
        io.OptionBuilder()
            .setTransports(['websocket'])
            .setTimeout(5000)
            .setAuth({'token': authProvider.token})
            .build(),
      );

      _setupSocketListeners(authProvider);
    } catch (e) {
      _connectionError = 'Failed to initialize socket connection: $e';
      notifyListeners();
    }
  }

  void _setupSocketListeners(AuthProvider authProvider) {
    _socket?.onConnect((_) {
      _isConnected = true;
      _connectionError = null;
      if (kDebugMode) {
        debugPrint('Socket connected');
      }
      notifyListeners();
    });

    _socket?.onDisconnect((_) {
      _isConnected = false;
      if (kDebugMode) {
        debugPrint('Socket disconnected');
      }
      notifyListeners();
    });

    _socket?.onConnectError((error) {
      _isConnected = false;
      _connectionError = 'Connection error: $error';
      if (kDebugMode) {
        debugPrint('Socket connection error: $error');
      }
      notifyListeners();
    });

    _socket?.on(SocketEvents.instantJobPing, (data) {
      if (kDebugMode) {
        debugPrint('Received instant job ping: $data');
      }
      try {
        _currentInstantJobPing = InstantJobPing.fromJson(data);
        _startAcceptanceTimer();
        notifyListeners();

        // Navigate to instant job notification screen
        if (_currentContext != null && _currentInstantJobPing != null) {
          Navigator.of(_currentContext!).pushNamed(
            AppRoutes.instantJobNotification,
            arguments: _currentInstantJobPing!.jobId,
          );
        }
      } catch (e) {
        if (kDebugMode) {
          debugPrint('Error parsing instant job ping: $e');
        }
      }
    });

    _socket?.on(SocketEvents.instantJobExpired, (data) {
      if (kDebugMode) {
        debugPrint('Instant job expired: $data');
      }
      _clearCurrentPing();
    });

    _socket?.on(SocketEvents.instantJobAccepted, (data) {
      if (kDebugMode) {
        debugPrint('Instant job accepted by another student: $data');
      }
      _clearCurrentPing();
    });

    _socket?.on(SocketEvents.jobConfirmed, (data) {
      if (kDebugMode) {
        debugPrint('Job confirmed: $data');
      }
      // Handle job confirmation logic
    });

    _socket?.on(SocketEvents.jobArrived, (data) {
      if (kDebugMode) {
        debugPrint('Job arrival confirmed: $data');
      }
      // Handle job arrival logic
    });

    _socket?.on(SocketEvents.jobCompleted, (data) {
      if (kDebugMode) {
        debugPrint('Job completed: $data');
      }
      // Handle job completion logic
    });
  }

  void _startAcceptanceTimer() {
    _acceptanceTimer?.cancel();
    _timeRemaining = 60; // 60 seconds

    _acceptanceTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _timeRemaining--;
      notifyListeners();

      if (_timeRemaining <= 0) {
        timer.cancel();
        _clearCurrentPing();
      }
    });
  }

  void _clearCurrentPing() {
    _acceptanceTimer?.cancel();
    _currentInstantJobPing = null;
    _timeRemaining = 0;
    notifyListeners();
  }

  Future<bool> acceptInstantJob(String jobId) async {
    if (_socket == null || !_isConnected) {
      return false;
    }

    try {
      _socket!.emit('instant-job-accept', {
        'jobId': jobId,
        'timestamp': DateTime.now().toIso8601String(),
      });

      // Clear the ping immediately after acceptance
      _clearCurrentPing();

      return true;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error accepting instant job: $e');
      }
      return false;
    }
  }

  Future<bool> rejectInstantJob(String jobId) async {
    if (_socket == null || !_isConnected) {
      return false;
    }

    try {
      _socket!.emit('instant-job-rejected', {
        'jobId': jobId,
        'timestamp': DateTime.now().toIso8601String(),
      });

      _clearCurrentPing();
      return true;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error rejecting instant job: $e');
      }
      return false;
    }
  }

  void confirmJobArrival(String jobId) {
    if (_socket == null || !_isConnected) return;

    _socket!.emit(SocketEvents.jobArrived, {
      'jobId': jobId,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  void markJobCompleted(String jobId) {
    if (_socket == null || !_isConnected) return;

    _socket!.emit(SocketEvents.jobCompleted, {
      'jobId': jobId,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  void disconnect() {
    _acceptanceTimer?.cancel();
    _socket?.disconnect();
    _socket = null;
    _isConnected = false;
    _currentInstantJobPing = null;
    _timeRemaining = 0;
    _connectionError = null;
    notifyListeners();
  }

  @override
  void dispose() {
    disconnect();
    super.dispose();
  }
}
