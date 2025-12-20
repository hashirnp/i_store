import 'package:i_store/features/Order/Domain/entities/order.dart';

class OrderNotificationMapper {
  static ({String title, String body, String sound}) map(
    OrderStatus status,
    String orderId,
  ) {
    switch (status) {
      case OrderStatus.processing:
        return (
          title: 'Order Placed 🎉',
          body: 'Your order $orderId has been placed successfully.',
          sound: 'order_success',
        );

      case OrderStatus.onTransisit:
        return (
          title: 'Order Shipped 🚚',
          body: 'Your order $orderId is on the way.',
          sound: 'order_shipped',
        );

      case OrderStatus.delivered:
        return (
          title: 'Order Delivered 📦',
          body: 'Your order $orderId has been delivered.',
          sound: 'order_delivered',
        );

      case OrderStatus.cancelled:
        return (
          title: 'Order Cancelled ❌',
          body: 'Your order $orderId has been cancelled.',
          sound: 'order_cancelled',
        );
    }
  }
}
