import 'package:pizzas_napoli/models/cart.dart';
import 'package:pizzas_napoli/models/order.dart';
import 'package:pizzas_napoli/models/order_status.dart';
import 'package:pizzas_napoli/models/pizza.dart';
import 'package:pizzas_napoli/models/pizza_base.dart';
import 'package:pizzas_napoli/models/pizza_category.dart';
import 'package:pizzas_napoli/models/user.dart';

String appName() {
  return "Pizzas 🍕 Napoli";
}

// Exercice 1
//permet de construire l'URL d'une image à partir de l'URL de base et l'id de l'image
String buildImageUrl({required String baseUrl, required String imageId}) {
  return '$baseUrl/assets/$imageId';
}

//permet de formatter le prix d'une pizza selon son prix et sa devise (€ par défaut)
String formatPrice(int price, {String currency = '€'}) {
  if (currency == "\$") {
    return '$currency $price';
  } else {
    return '$price $currency';
  }
}

// Exercices 1 à 4

void main() {
  // Exercice 1

  String pizzaName = 'Margherita';
  int pizzaPrice = 7;
  bool isAvailable = true;
  String? description;

  print(pizzaName); //Margherita
  print(pizzaPrice); //7
  print(isAvailable); //true
  print(description); //null

  String? nullableDescription;
  print(nullableDescription); //null

  List<String> ingredients = ['Saucisson Piquant', 'Origan', 'Olives Noires'];
  print(ingredients); //[Saucisson Piquant, Origan, Olives Noires]
  print(ingredients.length); //3
  print(ingredients.contains('Mozzarella')); //false

  const baseUrl = 'https://pizzas.shrp.dev';
  const testUuid = '79e11824-6a06-412c-9508-c5a446aa9e38';
  final imageUrl = buildImageUrl(baseUrl: baseUrl, imageId: testUuid);

  print(imageUrl);
  // https://pizzas.shrp.dev/assets/79e11824-6a06-412c-9508-c5a446aa9e38

  print(formatPrice(7)); //7 €
  print(formatPrice(7, currency: '£')); //7 £
  print(formatPrice(7, currency: '\$')); //$ 7
  //le caractère $ doit être échappé

  // Exercice 2

  // 2.1
  print(baseLabel(PizzaBase.tomate));
  print(baseLabel(PizzaBase.creme));
  print(baseLabel(PizzaBase.nature));

  // 2.2
  final margherita = Pizza(
    id: 'd088b172-ec12-44c9-8ca2-1d7096204316',
    name: 'Margherita',
    price: 7,
    base: PizzaBase.tomate,
    ingredients: ['Mozzarella', 'Basilic'],
    imageId: '6bd2f684-64fa-482c-a25f-81438064549e',
    category: PizzaCategory.tradition,
  );

  print(margherita); //Margherita - 7 € (tradition)
  print(margherita.imageUrl);
  //https://pizzas.shrp.dev/assets/6bd2f684-64fa-482c-a25f-81438064549e
  print(margherita.formattedPrice); //7 €
  print(margherita.baseLabel); //Sauce tomate
  print(margherita.isVegetarian); // false

  final discountedMargherita = margherita.copyWith(price: 5);
  print(discountedMargherita); //prix = 5€
  print(margherita.formattedPrice); // prix = 7 €

  final ortolana = Pizza(
    id: 'b1f3e2a0-0001-0001-0001-000000000013',
    name: 'Ortolana',
    price: 12,
    base: PizzaBase.tomate,
    ingredients: [
      'Mozzarella',
      'Courgettes',
      'Aubergines',
      'Poivrons',
      'Tomates cerises',
    ],
    category: PizzaCategory.vegetarienne,
  );

  print(ortolana.isVegetarian); // true

  final pizzaJson = {
    'id': 'b1f3e2a0-0001-0001-0001-000000000005',
    'name': 'Diavola',
    'price': 10,
    'base': 'Tomate',
    'ingredients': ['Saucisson Piquant', 'Origan', 'Olives Noires'],
    'image': null,
    'category': 'contemporaine',
  };
  final diavola = Pizza.fromJson(pizzaJson);
  print(diavola); //Diavola - 10 € (contemporaine)

  // Exercice 3

  Cart cart = Cart();
  print(cart.isEmpty); //true

  cart = cart.addItem(margherita);
  cart = cart.addItem(margherita);

  print(cart.itemCount); // 2

  cart = cart.addItem(diavola);
  print(cart.itemCount); // 3
  print(cart.formattedTotal); // 24 €

  cart = cart.updateQuantity(margherita.id, 1);
  print(cart.formattedTotal); // 17 €

  cart = cart.updateQuantity(margherita.id, 0);
  print(cart.contains(margherita.id)); // false
  print(cart.itemCount); // 1

  cart = cart.clear();
  print(cart.isEmpty); // true

  // Exercice 4

  // 4.1
  final User user = User(
    id: 'FB1E2E02-88B5-4368-8EB2-EB27BD94F470',
    email: 'john@doe.com',
    firstName: 'John',
    lastName: 'Doe',
  );
  print(user.fullName); //John Doe
  print(user); //John Doe <john@doe.com>

  Cart orderCart = Cart();
  orderCart = orderCart.addItem(margherita);
  orderCart = orderCart.addItem(diavola);

  // 4.3
  final Order order = Order.fromCart(
    id: '4099D4F8-B0DF-40EA-94D2-8B40AD6A2596',
    user: user,
    cart: orderCart,
  );

  print(order);
  //Order #4099D4F8-B0DF-40EA-94D2-8B40AD6A2596 — John Doe — 17 € — pending — 2026-03-26 21:50:30.324803

  print(order.itemCount); //2
  print(order.total); //17
  print(order.isActive); //true
  print(order.createdAt);

  // 4.2
  //itère sur les valeurs de l'enum OrderStatus et affiche chaque valeur traduite en français
  for (final OrderStatus status in OrderStatus.values) {
    print(statusLabel(status));
  }
  /*
  En attente
  Confirmée
  En préparation
  Prête
  Livrée
  Annulée
  */
}
