import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'local_notification_service.dart';

/// Firebase Cloud Messaging service for push notifications
class FcmService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final GetStorage _storage = GetStorage();
  final LocalNotificationService _localNotifications =
      LocalNotificationService();

  // Storage keys
  static const String _tokenKey = 'fcm_token';
  static const String _tokenTimestampKey = 'fcm_token_timestamp';

  // Token expiry duration (7 days)
  static const Duration _tokenExpiryDuration = Duration(days: 7);

  String? _fcmToken;
  String? get fcmToken => _fcmToken;

  /// Initialize FCM service
  Future<void> initialize() async {
    // Initialize local notifications first
    await _localNotifications.initialize();

    // Try to load cached token first
    await _loadCachedToken();

    // Request notification permissions
    await requestPermission();

    // Get or refresh token if needed
    await _getOrRefreshToken();

    // Configure message handlers
    _configureMessageHandlers();

    debugPrint('FCM Service initialized');
  }

  /// Load token from cache
  Future<void> _loadCachedToken() async {
    final cachedToken = _storage.read<String>(_tokenKey);
    if (cachedToken != null && cachedToken.isNotEmpty) {
      _fcmToken = cachedToken;
      debugPrint('FCM Token loaded from cache');
    }
  }

  /// Check if token needs refresh
  bool _shouldRefreshToken() {
    final timestampStr = _storage.read<String>(_tokenTimestampKey);
    if (timestampStr == null) return true;

    try {
      final timestamp = DateTime.parse(timestampStr);
      final now = DateTime.now();
      return now.difference(timestamp) > _tokenExpiryDuration;
    } catch (_) {
      return true;
    }
  }

  /// Get or refresh token based on cache status
  Future<void> _getOrRefreshToken() async {
    if (_fcmToken == null || _shouldRefreshToken()) {
      await getToken(forceRefresh: true);
    } else {
      debugPrint('Using cached FCM token (not expired)');
    }

    // Listen for token refresh from Firebase
    _messaging.onTokenRefresh.listen((newToken) {
      _saveToken(newToken);
      debugPrint('FCM Token auto-refreshed by Firebase');
    });
  }

  /// Request notification permission
  Future<bool> requestPermission() async {
    try {
      final settings = await _messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      final isAuthorized =
          settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      debugPrint('FCM Permission status: ${settings.authorizationStatus}');
      return isAuthorized;
    } catch (e) {
      debugPrint('Error requesting FCM permission: $e');
      return false;
    }
  }

  /// Get FCM token
  Future<String?> getToken({bool forceRefresh = false}) async {
    try {
      if (!forceRefresh && _fcmToken != null && !_shouldRefreshToken()) {
        return _fcmToken;
      }

      final newToken = await _messaging.getToken();
      if (newToken != null) {
        await _saveToken(newToken);
      }

      return _fcmToken;
    } catch (e) {
      debugPrint('Error getting FCM token: $e');
      return null;
    }
  }

  /// Save token to cache
  Future<void> _saveToken(String token) async {
    _fcmToken = token;
    await _storage.write(_tokenKey, token);
    await _storage.write(_tokenTimestampKey, DateTime.now().toIso8601String());
    debugPrint('FCM Token saved to cache');
  }

  /// Copy FCM token to clipboard
  Future<bool> copyTokenToClipboard() async {
    if (_fcmToken == null || _fcmToken!.isEmpty) return false;

    try {
      await Clipboard.setData(ClipboardData(text: _fcmToken!));
      return true;
    } catch (e) {
      debugPrint('Error copying token: $e');
      return false;
    }
  }

  /// Configure message handlers
  void _configureMessageHandlers() {
    // Handle foreground messages - show local notification
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Handle background message tap
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

    // Check for initial message (app opened from terminated state)
    _checkInitialMessage();
  }

  /// Handle foreground messages - show local notification
  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Foreground message received:');
    debugPrint('Title: ${message.notification?.title}');
    debugPrint('Body: ${message.notification?.body}');

    // Show local notification for foreground messages
    _localNotifications.showNotification(
      id: message.hashCode,
      title: message.notification?.title ?? 'News Update',
      body: message.notification?.body ?? '',
      payload: jsonEncode(message.data),
    );

    _onMessageReceived?.call(message);
  }

  /// Handle message when app is opened from background
  void _handleMessageOpenedApp(RemoteMessage message) {
    debugPrint('App opened from notification:');
    debugPrint('Title: ${message.notification?.title}');
    _onMessageTapped?.call(message);
  }

  /// Check for initial message
  Future<void> _checkInitialMessage() async {
    final message = await _messaging.getInitialMessage();
    if (message != null) {
      debugPrint('Initial message found:');
      debugPrint('Title: ${message.notification?.title}');
      _onMessageTapped?.call(message);
    }
  }

  /// Subscribe to a topic
  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      debugPrint('Subscribed to topic: $topic');
    } catch (e) {
      debugPrint('Error subscribing to topic: $e');
    }
  }

  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      debugPrint('Unsubscribed from topic: $topic');
    } catch (e) {
      debugPrint('Error unsubscribing from topic: $e');
    }
  }

  // Callbacks
  void Function(RemoteMessage)? _onMessageReceived;
  void Function(RemoteMessage)? _onMessageTapped;

  void setOnMessageReceived(void Function(RemoteMessage) callback) {
    _onMessageReceived = callback;
  }

  void setOnMessageTapped(void Function(RemoteMessage) callback) {
    _onMessageTapped = callback;
  }
}

/// Background message handler (must be top-level function)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background message received:');
  debugPrint('Title: ${message.notification?.title}');
  debugPrint('Body: ${message.notification?.body}');

  // For background messages, Firebase automatically shows the notification
  // No need to manually show it here
}
