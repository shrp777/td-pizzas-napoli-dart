import 'cart.dart';
import 'cart_item.dart';
import 'order_status.dart';
import 'user.dart';

class Order {
  final String id;
  final User user;
  final List<CartItem> items;
  final int total;
  final OrderStatus status;
  final DateTime createdAt;

  Order({
    required this.id,
    required this.user,
    required this.items,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  //calcule le total
  int get itemCount => items.fold(0, (acc, item) => acc + item.quantity);

  bool get isActive =>
      status == OrderStatus.pending ||
      status == OrderStatus.confirmed ||
      status == OrderStatus.preparing;

  factory Order.fromCart({
    required String id,
    required User user,
    required Cart cart,
  }) {
    return Order(
      id: id,
      user: user,
      items: List<CartItem>.from(cart.items),
      total: cart.total,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
    );
  }

  @override
  String toString() =>
      'Order #$id - ${user.fullName} - $total € - ${status.name} - $createdAt';
}
