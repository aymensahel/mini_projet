import 'cart_item.dart';

class Cart {
  static final Cart _instance = Cart._internal();
  factory Cart() => _instance;
  Cart._internal();

  final List<CartItem> items = [];

  void addItem(CartItem item) {
    final index = items.indexWhere((e) => e.name == item.name);
    if (index >= 0) {
      items[index].quantity++;
    } else {
      items.add(item);
    }
  }

  void clear() {
    items.clear();
  }

  bool get isEmpty => items.isEmpty;

  int get totalItems =>
      items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.fold(0, (sum, item) => sum + item.priceValue * item.quantity);
}
