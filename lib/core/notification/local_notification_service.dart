import 'dart:developer';
import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/network/dio_client.dart';
import 'package:i_store/features/Order/ui/my_orders_page.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

enum OrderNotificationType { success, shipped, delivered, cancelled }

class OrderNotificationChannels {
  static const success = AndroidNotificationChannel(
    'order_success',
    'Order Success',
    description: 'Order placed successfully',
    importance: Importance.max,
    sound: RawResourceAndroidNotificationSound('order_success'),
  );

  static const shipped = AndroidNotificationChannel(
    'order_shipped',
    'Order Shipped',
    description: 'Order shipped',
    importance: Importance.max,
    sound: RawResourceAndroidNotificationSound('order_shipped'),
  );

  static const delivered = AndroidNotificationChannel(
    'order_delivered',
    'Order Delivered',
    description: 'Order delivered',
    importance: Importance.max,
    sound: RawResourceAndroidNotificationSound('order_delivered'),
  );

  static const cancelled = AndroidNotificationChannel(
    'order_cancelled',
    'Order Cancelled',
    description: 'Order cancelled',
    importance: Importance.max,
    sound: RawResourceAndroidNotificationSound('order_cancelled'),
  );

  static AndroidNotificationChannel byType(OrderNotificationType type) {
    switch (type) {
      case OrderNotificationType.success:
        return success;
      case OrderNotificationType.shipped:
        return shipped;
      case OrderNotificationType.delivered:
        return delivered;
      case OrderNotificationType.cancelled:
        return cancelled;
    }
  }
}

class OrderNotificationIOS {
  static String sound(OrderNotificationType type) {
    switch (type) {
      case OrderNotificationType.success:
        return 'order_success.wav';
      case OrderNotificationType.shipped:
        return 'order_shipped.wav';
      case OrderNotificationType.delivered:
        return 'order_delivered.wav';
      case OrderNotificationType.cancelled:
        return 'order_cancelled.wav';
    }
  }
}

@LazySingleton()
class LocalNotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  final DioClient _dio;

  LocalNotificationService(this._dio);

  Future<void> init() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
      onDidReceiveBackgroundNotificationResponse: _onNotificationTap,
    );

    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    for (final channel in [
      OrderNotificationChannels.success,
      OrderNotificationChannels.shipped,
      OrderNotificationChannels.delivered,
      OrderNotificationChannels.cancelled,
    ]) {
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(channel);
    }
  }

  Future<void> showOrderNotification({
    required int id,
    required String title,
    required String body,
    required OrderNotificationType type,
    String? imageUrl,
    String? payload,
  }) async {
    final channel = OrderNotificationChannels.byType(type);
    final imagePath = imageUrl != null
        ? await _downloadAndSaveImage(imageUrl, 'order_$id')
        : null;

    final androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.max,
      priority: Priority.high,
      sound: channel.sound,
      styleInformation: imagePath != null
          ? BigPictureStyleInformation(
              FilePathAndroidBitmap(imagePath),
              hideExpandedLargeIcon: true,
            )
          : null,
    );

    final iosDetails = DarwinNotificationDetails(
      sound: OrderNotificationIOS.sound(type),
      attachments: imagePath != null
          ? [DarwinNotificationAttachment(imagePath)]
          : null,
    );

    await _plugin.show(
      id,
      title,
      body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
      payload: payload,
    );
  }

  Future<String?> _downloadAndSaveImage(String url, String fileName) async {
    try {
      final dir = await getTemporaryDirectory();
      final path = '${dir.path}/$fileName.jpg';

      final response = await _dio.getBytes(url);
      await File(path).writeAsBytes(response.data!);

      return path;
    } catch (e) {
      log('Image download failed: $e');
      return null;
    }
  }

  static void _onNotificationTap(NotificationResponse response) {
    getIt<NavigationService>().push(const MyOrdersPage());
  }
}
