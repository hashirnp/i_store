import 'dart:math';

class OrderUtils {
  static String generateOrderId() {
    return 'ORD-${DateTime.now().millisecondsSinceEpoch}';
  }

  static String generateTransactionId() {
    final random = Random();
    return 'TXN-${random.nextInt(99999999)}';
  }
}
