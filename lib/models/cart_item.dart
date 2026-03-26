import 'pizza.dart';

class CartItem {
  final Pizza pizza;
  final int quantity;

  CartItem({required this.pizza, required this.quantity});

  //calcule le sous-total (prix unitaire * quantité)
  int get subtotal => pizza.price * quantity;

  //formate le sous-total
  String get formattedSubtotal => '$subtotal €';

  CartItem copyWith({Pizza? pizza, int? quantity}) {
    return CartItem(
      pizza: pizza ?? this.pizza,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  String toString() => '${pizza.name} * $quantity = $formattedSubtotal';
}
