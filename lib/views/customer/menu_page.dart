import 'package:flutter/material.dart';
import '../../models/app_user.dart';
import '../../services/menu_service.dart';
import '../../components/menu_item_card.dart';

class CustomerMenuPage extends StatelessWidget {
  final AppUser user;
  CustomerMenuPage({super.key, required this.user});

  final _menuService = MenuService();

  void _todo(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('TODO(HW): $msg')));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _menuService.getMenu(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
        final menu = snapshot.data!;

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: menu.length,
          itemBuilder: (context, i) {
            final item = menu[i];
            return MenuItemCard(
              item: item,
              trailing: FilledButton(
                onPressed: () {
                  // TODO(HW): 加入購物車（Cart state）— Provider/BLoC
                  _todo(context, 'AddToCart(${item.name})');
                },
                child: const Text('Add'),
              ),
            );
          },
        );
      },
    );
  }
}
