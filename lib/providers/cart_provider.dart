import 'package:flutter/foundation.dart'; // Gives us ChangeNotifier

// 1. A simple class to hold the data for an item in the cart
class CartItem {
  final String id;       // The unique product ID
  final String name;
  final double price;
  int quantity;           // Quantity can change, so it's not final

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,    // Default to 1 when added
  });
}

// 2. The CartProvider class "mixes in" ChangeNotifier
class CartProvider with ChangeNotifier {

  // 3. Private list of items
  final List<CartItem> _items = [];

  // 4. Public getter to read the list
  List<CartItem> get items => _items;

  // 5. Total quantity of items
  int get itemCount {
    int total = 0;
    for (var item in _items) {
      total += item.quantity;
    }
    return total;
  }

  // 6. Total price of all items
  double get totalPrice {
    double total = 0.0;
    for (var item in _items) {
      total += (item.price * item.quantity);
    }
    return total;
  }

  // 7. Add item to cart
  void addItem(String id, String name, double price) {
    var index = _items.indexWhere((item) => item.id == id);

    if (index != -1) {
      // 8. If already in cart, increase quantity
      _items[index].quantity++;
    } else {
      // 9. If not, add new item
      _items.add(CartItem(id: id, name: name, price: price));
    }

    // 10. Notify listeners
    notifyListeners();
  }

  // 11. Remove item from cart
  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
