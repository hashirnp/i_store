import 'package:i_store/core/notification/local_notification_service.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';

class NotificaitonHelper {
  static OrderNotificationType getNotificationType(OrderStatus orderStatus) {
    switch (orderStatus) {
      case OrderStatus.cancelled:
        return OrderNotificationType.cancelled;
      case OrderStatus.delivered:
        return OrderNotificationType.delivered;
      case OrderStatus.onTransisit:
        return OrderNotificationType.shipped;
      default:
        return OrderNotificationType.success;
    }
  }
}
