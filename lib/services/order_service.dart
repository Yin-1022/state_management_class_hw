import '../models/order.dart';

class OrderService {
  final List<Order> _orders = [];

  Future<List<Order>> getAllOrders() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_orders);
  }

  Future<List<Order>> getOrdersByCustomer(String username) async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List.unmodifiable(_orders.where((o) => o.customerUsername == username));
  }

  Future<Order> createOrder(Order order) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _orders.add(order);
    return order;
  }

  Future<Order> updateOrderStatus(String orderId, OrderStatus status) async {
    await Future.delayed(const Duration(milliseconds: 250));
    final idx = _orders.indexWhere((o) => o.id == orderId);
    if (idx == -1) throw Exception('Order not found');
    _orders[idx] = _orders[idx].copyWith(status: status);
    return _orders[idx];
  }
}
