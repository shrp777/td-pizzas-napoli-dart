import 'pizza_base.dart';
import 'pizza_category.dart';

class Pizza {
  final String id;
  final String name;
  final int price;
  final PizzaBase base;
  final List<String> ingredients;

  final String? imageId;

  final PizzaCategory category;

  Pizza({
    required this.id,
    required this.name,
    required this.price,
    required this.base,
    required this.ingredients,
    this.imageId,
    required this.category,
  });

  String? get imageUrl =>
      imageId == null ? null : 'https://pizzas.shrp.dev/assets/$imageId';

  String get formattedPrice => '$price €';

  bool get isVegetarian => category == PizzaCategory.vegetarienne;

  String get baseLabel {
    switch (base) {
      case PizzaBase.tomate:
        return 'Sauce tomate';
      case PizzaBase.creme:
        return 'Crème fraîche';
      case PizzaBase.nature:
        return 'Nature';
    }
  }

  Pizza copyWith({
    String? id,
    String? name,
    int? price,
    PizzaBase? base,
    List<String>? ingredients,
    String? imageId,
    PizzaCategory? category,
  }) {
    return Pizza(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      base: base ?? this.base,
      ingredients: ingredients ?? this.ingredients,
      imageId: imageId ?? this.imageId,
      category: category ?? this.category,
    );
  }

  factory Pizza.fromJson(Map<String, dynamic> json) {
    const baseMapping = {
      'tomate': PizzaBase.tomate,
      'crème': PizzaBase.creme,
      'nature': PizzaBase.nature,
    };

    const categoryMapping = {
      'tradition': PizzaCategory.tradition,
      'contemporaine': PizzaCategory.contemporaine,
      'végétarienne': PizzaCategory.vegetarienne,
    };

    final rawBase = (json['base'] as String).toLowerCase();
    final rawCategory = (json['category'] as String).toLowerCase();

    final pizzaBase = baseMapping[rawBase];
    final pizzaCategory = categoryMapping[rawCategory];

    if (pizzaBase == null) {
      throw ArgumentError('Unknown pizza base value: "$rawBase"');
    }
    if (pizzaCategory == null) {
      throw ArgumentError('Unknown pizza category value: "$rawCategory"');
    }

    return Pizza(
      id: json['id'] as String,
      name: json['name'] as String,
      price: json['price'] as int,
      base: pizzaBase,
      ingredients: List<String>.from(json['ingredients'] as List),
      imageId: json['image'] as String?,
      category: pizzaCategory,
    );
  }

  @override
  String toString() => '$name - $formattedPrice (${category.name})';
}
