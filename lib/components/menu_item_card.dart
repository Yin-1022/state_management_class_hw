import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final Widget? trailing;

  const MenuItemCard({
    super.key,
    required this.item,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(item.name),
        subtitle: Text('${item.category} • ${item.description}\n\$${item.price}'),
        isThreeLine: true,
        trailing: trailing,
      ),
    );
  }
}

