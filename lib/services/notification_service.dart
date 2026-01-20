import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../utils/constants.dart';

class NotificationService {
  static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    // Request permission for notifications
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Initialize local notifications
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Create notification channels for Android
    await _createNotificationChannels();

    // Get FCM token
    final fcmToken = await _firebaseMessaging.getToken();
    if (kDebugMode) {
      debugPrint('FCM Token: $fcmToken');
    }

    // Handle background messages
    FirebaseMessaging.onMessage.listen(_onForegroundMessage);

    // Handle when app is opened from terminated state
    FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);
  }

  static Future<void> _createNotificationChannels() async {
    const AndroidNotificationChannel instantJobsChannel = AndroidNotificationChannel(
      NotificationChannels.instantJobs,
      'Instant Jobs',
      description: 'Notifications for instant job opportunities',
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
      showBadge: true,
    );

    const AndroidNotificationChannel jobUpdatesChannel = AndroidNotificationChannel(
      NotificationChannels.jobUpdates,
      'Job Updates',
      description: 'Updates on your job applications and progress',
      importance: Importance.defaultImportance,
      playSound: true,
      enableVibration: true,
      showBadge: true,
    );

    const AndroidNotificationChannel generalChannel = AndroidNotificationChannel(
      NotificationChannels.general,
      'General',
      description: 'General notifications from Norix',
      importance: Importance.low,
      playSound: false,
      enableVibration: false,
      showBadge: true,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(instantJobsChannel);

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(jobUpdatesChannel);

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(generalChannel);
  }

  static void _onForegroundMessage(RemoteMessage message) {
    if (kDebugMode) {
      debugPrint('Received foreground message: ${message.notification?.title}');
    }

    final notification = message.notification;
    final data = message.data;

    if (notification != null) {
      _showLocalNotification(
        title: notification.title ?? 'Norix',
        body: notification.body ?? '',
        data: data,
      );
    }
  }

  static void _onMessageOpenedApp(RemoteMessage message) {
    if (kDebugMode) {
      debugPrint('App opened from notification: ${message.data}');
    }
    // Handle navigation based on notification data
    _handleNotificationNavigation(message.data);
  }

  static void _onNotificationTapped(NotificationResponse response) {
    if (kDebugMode) {
      debugPrint('Notification tapped: ${response.payload}');
    }
    if (response.payload != null) {
      final data = _parsePayload(response.payload!);
      _handleNotificationNavigation(data);
    }
  }

  static Future<void> _showLocalNotification({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    String channelId = NotificationChannels.general;
    final notificationId = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    // Determine channel based on notification type
    if (data != null) {
      final type = data['type'];
      switch (type) {
        case 'instant_job':
          channelId = NotificationChannels.instantJobs;
          break;
        case 'job_update':
          channelId = NotificationChannels.jobUpdates;
          break;
        default:
          channelId = NotificationChannels.general;
      }
    }

    final String channelName = channelId == NotificationChannels.instantJobs 
        ? 'Instant Jobs'
        : channelId == NotificationChannels.jobUpdates
            ? 'Job Updates'
            : 'General';
    
    final String channelDescription = channelId == NotificationChannels.instantJobs
        ? 'Notifications for instant job opportunities'
        : channelId == NotificationChannels.jobUpdates
            ? 'Updates on your job applications and progress'
            : 'General notifications from Norix';

    final AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      notificationId,
      title,
      body,
      details,
      payload: data != null ? _encodePayload(data) : null,
    );
  }

  static void _handleNotificationNavigation(Map<String, dynamic> data) {
    final type = data['type'];
    final jobId = data['jobId'];

    switch (type) {
      case 'instant_job':
        if (jobId != null) {
          // Navigate to instant job details
          if (kDebugMode) {
            debugPrint('Navigate to instant job: $jobId');
          }
          // You'll need to implement navigation logic here
        }
        break;
      case 'job_accepted':
        if (jobId != null) {
          // Navigate to job details
          if (kDebugMode) {
            debugPrint('Navigate to job: $jobId');
          }
        }
        break;
      case 'job_update':
        // Navigate to relevant screen
        if (kDebugMode) {
          debugPrint('Navigate to updates');
        }
        break;
      default:
        if (kDebugMode) {
          debugPrint('Unknown notification type: $type');
        }
    }
  }

  static String? _encodePayload(Map<String, dynamic> data) {
    return Uri.encodeComponent(data.toString());
  }

  static Map<String, dynamic> _parsePayload(String payload) {
    try {
      Uri.decodeComponent(payload);
      // Parse the string back to map (this is a simplified implementation)
      // In a real app, you'd want more robust parsing
      return {};
    } catch (e) {
      return {};
    }
  }

  static Future<String?> getFCMToken() async {
    return await _firebaseMessaging.getToken();
  }

  static Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  static Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }
}
