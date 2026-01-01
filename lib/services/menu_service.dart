import '../models/menu_item.dart';

class MenuService {
  Future<List<MenuItem>> getMenu() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return const [
      MenuItem(id: 'm1', name: 'Latte', price: 130, category: 'Coffee', description: 'Milk + espresso'),
      MenuItem(id: 'm2', name: 'Americano', price: 90, category: 'Coffee', description: 'Espresso + water'),
      MenuItem(id: 'm3', name: 'Mocha', price: 150, category: 'Coffee', description: 'Chocolate + milk'),
      MenuItem(id: 'm4', name: 'Tea', price: 70, category: 'Tea', description: 'Black tea'),
    ];
  }
}
