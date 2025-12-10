import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import '../../data/services/fcm_service.dart';

/// Notification controller for managing notification state with GetX
class NotificationController extends GetxController {
  final FcmService _fcmService = Get.find<FcmService>();

  // Observable states
  final RxBool isPermissionGranted = false.obs;
  final RxBool isLoading = false.obs;
  final RxString fcmToken = ''.obs;
  final RxBool isTokenVisible = false.obs;
  final RxList<NotificationItem> notifications = <NotificationItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    _initializeNotifications();
  }

  /// Initialize notifications
  Future<void> _initializeNotifications() async {
    isLoading.value = true;

    try {
      await _fcmService.initialize();

      // Update states
      isPermissionGranted.value = await _fcmService.requestPermission();
      fcmToken.value = _fcmService.fcmToken ?? '';

      // Set callbacks
      _fcmService.setOnMessageReceived(_onMessageReceived);
      _fcmService.setOnMessageTapped(_onMessageTapped);

      // Subscribe to default topics only if permission granted
      if (isPermissionGranted.value) {
        await _fcmService.subscribeToTopic('news');
        await _fcmService.subscribeToTopic('general');
      }
    } catch (e) {
      Get.snackbar(
        'Notification Error',
        'Failed to initialize notifications',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Handle foreground message
  void _onMessageReceived(RemoteMessage message) {
    final notification = NotificationItem(
      id: message.messageId ?? DateTime.now().toString(),
      title: message.notification?.title ?? 'News Update',
      body: message.notification?.body ?? '',
      data: message.data,
      receivedAt: DateTime.now(),
    );

    notifications.insert(0, notification);
    // Local notification is shown by FcmService, no snackbar needed
  }

  /// Handle notification tap
  void _onMessageTapped(RemoteMessage message) {
    final data = message.data;

    if (data.containsKey('articleId')) {
      // Navigate to article detail
    }
  }

  /// Handle notification item tap
  void _handleNotificationTap(NotificationItem notification) {
    if (notification.data.containsKey('articleId')) {
      // Navigate to article
    }
  }

  /// Request permission manually
  Future<void> requestPermission() async {
    isLoading.value = true;
    try {
      isPermissionGranted.value = await _fcmService.requestPermission();

      if (isPermissionGranted.value) {
        await _fcmService.getToken();
        fcmToken.value = _fcmService.fcmToken ?? '';

        await _fcmService.subscribeToTopic('news');
        await _fcmService.subscribeToTopic('general');
      }
    } finally {
      isLoading.value = false;
    }
  }

  /// Toggle notifications
  Future<void> toggleNotifications(bool enable) async {
    if (enable) {
      await requestPermission();
    } else {
      await _fcmService.unsubscribeFromTopic('news');
      await _fcmService.unsubscribeFromTopic('general');
      isPermissionGranted.value = false;
    }
  }

  /// Toggle token visibility
  void toggleTokenVisibility() {
    isTokenVisible.value = !isTokenVisible.value;
  }

  /// Copy token to clipboard
  Future<void> copyToken() async {
    if (fcmToken.value.isEmpty) {
      Get.snackbar(
        'Error',
        'No token available',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final success = await _fcmService.copyTokenToClipboard();
    if (success) {
      Get.snackbar(
        'Copied!',
        'FCM Token copied to clipboard',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      Get.snackbar(
        'Error',
        'Failed to copy token',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  /// Refresh FCM token manually
  Future<void> refreshToken() async {
    isLoading.value = true;
    try {
      await _fcmService.getToken(forceRefresh: true);
      fcmToken.value = _fcmService.fcmToken ?? '';
      Get.snackbar(
        'Token Refreshed',
        'FCM Token has been updated',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Subscribe to category
  Future<void> subscribeToCategory(String category) async {
    await _fcmService.subscribeToTopic(category);
  }

  /// Unsubscribe from category
  Future<void> unsubscribeFromCategory(String category) async {
    await _fcmService.unsubscribeFromTopic(category);
  }

  /// Clear all notifications
  void clearNotifications() {
    notifications.clear();
  }

  /// Mark notification as read
  void markAsRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      final notification = notifications[index];
      notifications[index] = notification.copyWith(isRead: true);
    }
  }
}

/// Notification item model
class NotificationItem {
  final String id;
  final String title;
  final String body;
  final Map<String, dynamic> data;
  final DateTime receivedAt;
  final bool isRead;

  NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    this.data = const {},
    required this.receivedAt,
    this.isRead = false,
  });

  NotificationItem copyWith({
    String? id,
    String? title,
    String? body,
    Map<String, dynamic>? data,
    DateTime? receivedAt,
    bool? isRead,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      data: data ?? this.data,
      receivedAt: receivedAt ?? this.receivedAt,
      isRead: isRead ?? this.isRead,
    );
  }
}
