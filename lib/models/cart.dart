import 'cart_item.dart';
import 'pizza.dart';

class Cart {
  final List<CartItem> items;

  Cart({List<CartItem>? items}) : items = items ?? [];

  int get total => items.fold(0, (acc, item) => acc + item.subtotal);

  int get itemCount => items.fold(0, (acc, item) => acc + item.quantity);

  bool get isEmpty => items.isEmpty;

  String get formattedTotal => '$total €';

  Cart addItem(Pizza pizza, {int quantity = 1}) {
    final index = items.indexWhere((item) => item.pizza.id == pizza.id);

    if (index == -1) {
      return Cart(
        items: [
          ...items,
          CartItem(pizza: pizza, quantity: quantity),
        ],
      );
    }

    final updatedItems = items.map((item) {
      if (item.pizza.id == pizza.id) {
        return item.copyWith(quantity: item.quantity + quantity);
      }
      return item;
    }).toList();

    return Cart(items: updatedItems);
  }

  Cart removeItem(String pizzaId) {
    return Cart(
      items: items.where((item) => item.pizza.id != pizzaId).toList(),
    );
  }

  Cart updateQuantity(String pizzaId, int quantity) {
    if (quantity <= 0) return removeItem(pizzaId);

    return Cart(
      items: items.map((item) {
        if (item.pizza.id == pizzaId) {
          return item.copyWith(quantity: quantity);
        }
        return item;
      }).toList(),
    );
  }

  Cart clear() => Cart();

  bool contains(String pizzaId) {
    return items.indexWhere((item) => item.pizza.id == pizzaId) != -1;
  }

  @override
  String toString() {
    if (isEmpty) return 'Cart (empty)';
    final lines = items.map((item) => '  $item').join('\n');
    return 'Cart ($itemCount items - $formattedTotal):\n$lines';
  }
}
