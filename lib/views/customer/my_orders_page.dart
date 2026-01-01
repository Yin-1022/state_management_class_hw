import 'package:flutter/material.dart';
import '../../models/app_user.dart';
import '../../models/order.dart';
import '../../components/order_card.dart';

class CustomerMyOrdersPage extends StatelessWidget {
  final AppUser user;
  const CustomerMyOrdersPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    // TODO(HW): 應該從「訂單狀態」拿到 customer 自己的 orders
    final demoOrders = <Order>[];

    if (demoOrders.isEmpty) {
      return const Center(child: Text('No orders (TODO: connect order state)'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: demoOrders.length,
      itemBuilder: (_, i) => OrderCard(
        order: demoOrders[i],
        showCustomer: false,
      ),
    );
  }
}
