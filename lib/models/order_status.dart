enum OrderStatus { pending, confirmed, preparing, ready, delivered, cancelled }

//retourne la traduction française du statut
String statusLabel(OrderStatus status) {
  switch (status) {
    case OrderStatus.pending:
      return 'En attente';
    case OrderStatus.confirmed:
      return 'Confirmée';
    case OrderStatus.preparing:
      return 'En préparation';
    case OrderStatus.ready:
      return 'Prête';
    case OrderStatus.delivered:
      return 'Livrée';
    case OrderStatus.cancelled:
      return 'Annulée';
  }
}
