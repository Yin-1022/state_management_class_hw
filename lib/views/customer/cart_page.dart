import 'package:flutter/material.dart';
import '../../models/app_user.dart';

class CustomerCartPage extends StatelessWidget {
  final AppUser user;
  const CustomerCartPage({super.key, required this.user});

  void _todo(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('TODO(HW): $msg')));
  }

  @override
  Widget build(BuildContext context) {
    // TODO(HW): 這些都應該來自「購物車狀態」
    final cartItems = const <String>[];
    final totalPrice = 0;

    if (cartItems.isEmpty) {
      return const Center(child: Text('Cart is empty (TODO: connect cart state)'));
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (_, i) => ListTile(title: Text(cartItems[i])),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: \$$totalPrice'),
              FilledButton(
                onPressed: () {
                  // TODO(HW): 送出訂單（Order state）並清空購物車
                  _todo(context, 'SubmitOrder(customer=${user.username})');
                },
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
