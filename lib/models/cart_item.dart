class CartItem {
  final String name;
  final String image;
  final double priceValue;
  int quantity;

  CartItem({
    required this.name,
    required String price,
    required this.image,
    this.quantity = 1,
  }) : priceValue =
            double.parse(price.replaceAll(RegExp(r'[^0-9]'), ''));
}
