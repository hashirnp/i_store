import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';

enum OrderStatus { processing, onTransisit, delivered, cancelled }

class OrderModel {
  final String orderId;
  final String paymentId;
  final List<CartItem> products;
  final OrderStatus orderStatus;
  final DateTime orderTime;
  final String userId;

  OrderModel({
    required this.orderId,
    required this.paymentId,
    required this.products,
    required this.orderStatus,
    required this.orderTime,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'order_id': orderId,
      'payment_id': paymentId,
      'products': products.map((CartItem e) => e.toMap()).toList(),
      'order_status': orderStatus.name,
      'order_time': Timestamp.fromDate(orderTime),
      'user_id': userId,
    };
  }

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderId: map['order_id'] as String,
      paymentId: map['payment_id'] as String,
      products: (map['products'] as List<dynamic>)
          .map((e) => CartItem.fromMap(e as Map<String, dynamic>))
          .toList(),
      orderStatus: OrderStatus.values.firstWhere(
        (e) => e.name == map['order_status'],
        orElse: () => OrderStatus.processing,
      ),
      orderTime: (map['order_time'] as Timestamp).toDate(),
      userId: map['user_id'] as String,
    );
  }
}
