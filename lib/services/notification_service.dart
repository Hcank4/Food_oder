import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  // Khởi tạo notification service
  Future<void> initialize() async {
    try {
      // Khởi tạo timezone
      tz.initializeTimeZones();

      // Cấu hình cho Android
      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      // Cấu hình cho iOS
      const DarwinInitializationSettings iOSSettings =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      // Cấu hình chung
      const InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iOSSettings,
      );

      // Khởi tạo
      await _notifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {
          print('Notification tapped: ${response.payload}');
        },
      );
    } catch (e) {
      print('Error initializing notifications: $e');
    }
  }

  // Hiển thị notification ngay lập tức
  Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    try {
      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
        'food_delivery_channel',
        'Đơn hàng',
        channelDescription: 'Thông báo về đơn hàng',
        importance: Importance.high,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
      );

      const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const NotificationDetails platformDetails = NotificationDetails(
        android: androidDetails,
        iOS: iOSDetails,
      );

      await _notifications.show(
        id,
        title,
        body,
        platformDetails,
        payload: payload,
      );
    } catch (e) {
      print('Error showing notification: $e');
    }
  }

  // Notification khi đơn hàng được đặt
  Future<void> notifyOrderPlaced(String orderId, double amount) async {
    await showInstantNotification(
      id: orderId.hashCode,
      title: '🎉 Đặt hàng thành công!',
      body: 'Đơn hàng #$orderId - ${amount.toStringAsFixed(0)}₫ đang được xử lý',
      payload: 'order:$orderId',
    );
  }

  // Notification khi trạng thái đơn hàng thay đổi
  Future<void> notifyOrderStatusChanged(
    String orderId,
    String statusText,
  ) async {
    String emoji = '📦';
    String message = 'Trạng thái đơn hàng đã được cập nhật';

    if (statusText.contains('xác nhận')) {
      emoji = '✅';
      message = 'Đơn hàng của bạn đã được xác nhận';
    } else if (statusText.contains('chuẩn bị')) {
      emoji = '👨‍🍳';
      message = 'Nhà hàng đang chuẩn bị món ăn';
    } else if (statusText.contains('giao')) {
      if (statusText.contains('Đang')) {
        emoji = '🚚';
        message = 'Shipper đang trên đường đến';
      } else {
        emoji = '🎊';
        message = 'Đơn hàng đã được giao thành công!';
      }
    } else if (statusText.contains('hủy')) {
      emoji = '❌';
      message = 'Đơn hàng đã bị hủy';
    }

    await showInstantNotification(
      id: orderId.hashCode,
      title: '$emoji $statusText',
      body: 'Đơn #$orderId - $message',
      payload: 'order:$orderId',
    );
  }

  // Notification khuyến mãi
  Future<void> notifyPromotion(String title, String message) async {
    await showInstantNotification(
      id: DateTime.now().millisecondsSinceEpoch,
      title: '🎁 $title',
      body: message,
      payload: 'promotion',
    );
  }

  // Schedule notification
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? payload,
  }) async {
    try {
      await _notifications.zonedSchedule(
        id,
        title,
        body,
        tz.TZDateTime.from(scheduledTime, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'food_delivery_channel',
            'Đơn hàng',
            channelDescription: 'Thông báo về đơn hàng',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
    } catch (e) {
      print('Error scheduling notification: $e');
    }
  }

  // Hủy notification
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  // Hủy tất cả notification
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }
}