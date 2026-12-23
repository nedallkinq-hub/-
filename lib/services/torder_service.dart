import 'package:firebase_database/firebase_database.dart';
import '../models/order_model.dart';

class OrderService {
  static const String databaseUrl =
      'https://erification-default-rtdb.firebaseio.com';

  final DatabaseReference _ordersRef = FirebaseDatabase.instanceFor(
    app: FirebaseDatabase.instance.app,
    databaseURL: databaseUrl,
  ).ref('orders');

  Future<String> createOrder(TextileOrder order) async {
    final newRef = _ordersRef.push();
    await newRef.set(order.toMap());
    return newRef.key ?? '';
  }

  Stream<List<TextileOrder>> watchOrders() {
    return _ordersRef.orderByChild('createdAt').onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw is! Map) return <TextileOrder>[];

      final orders = <TextileOrder>[];
      raw.forEach((key, value) {
        if (value is Map) {
          orders.add(TextileOrder.fromMap(key.toString(), value));
        }
      });

      orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return orders;
    });
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    await _ordersRef.child(orderId).child('status').set(status);
  }
}
