enum PizzaBase { tomate, creme, nature }

//retourne la traduction française de l'enum
String baseLabel(PizzaBase base) {
  switch (base) {
    case PizzaBase.tomate:
      return 'Sauce tomate';
    case PizzaBase.creme:
      return 'Crème fraîche';
    case PizzaBase.nature:
      return 'Nature';
  }
}
