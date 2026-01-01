import 'package:flutter/material.dart';
import '../../models/app_user.dart';
import '../login_page.dart';
import 'all_orders_page.dart';

class StoreHomePage extends StatelessWidget {
  final AppUser user;
  const StoreHomePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Store • ${user.displayName}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // TODO(HW): logout 應該清除登入狀態
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
            },
          ),
        ],
      ),
      body: StoreAllOrdersPage(user: user),
    );
  }
}
