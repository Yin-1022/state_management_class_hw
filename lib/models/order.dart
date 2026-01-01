import 'menu_item.dart';

enum OrderStatus { pending, accepted, completed }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return '未接單';
      case OrderStatus.accepted:
        return '已接單';
      case OrderStatus.completed:
        return '完成訂單';
    }
  }
}

class OrderLine {
  final MenuItem item;
  final int qty;

  const OrderLine({required this.item, required this.qty});

  int get lineTotal => item.price * qty;
}

class Order {
  final String id;
  final String customerUsername;
  final DateTime createdAt;
  final OrderStatus status;
  final List<OrderLine> lines;

  const Order({
    required this.id,
    required this.customerUsername,
    required this.createdAt,
    required this.status,
    required this.lines,
  });

  int get total => lines.fold(0, (sum, l) => sum + l.lineTotal);

  Order copyWith({
    OrderStatus? status,
    List<OrderLine>? lines,
  }) {
    return Order(
      id: id,
      customerUsername: customerUsername,
      createdAt: createdAt,
      status: status ?? this.status,
      lines: lines ?? this.lines,
    );
  }
}
