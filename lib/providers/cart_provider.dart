import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/restaurant.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItems => _items.fold(0, (sum, i) => sum + i.quantity);

  double get subtotal => _items.fold(0.0, (sum, i) => sum + i.totalPrice);

  double get deliveryFee => _items.isEmpty ? 0 : 25.0;

  double get total => subtotal + deliveryFee;

  void addItem({
    required MenuItem menuItem,
    required Restaurant restaurant,
    required String selectedPortion,
    List<ExtraItem> selectedExtras = const [],
    int quantity = 1,
  }) {
    final existingIndex = _items.indexWhere(
      (i) =>
          i.menuItem.id == menuItem.id &&
          i.selectedPortion == selectedPortion,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += quantity;
    } else {
      _items.add(CartItem(
        menuItem: menuItem,
        restaurant: restaurant,
        quantity: quantity,
        selectedPortion: selectedPortion,
        selectedExtras: selectedExtras,
      ));
    }
    notifyListeners();
  }

  void removeItem(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void incrementItem(int index) {
    _items[index].quantity++;
    notifyListeners();
  }

  void decrementItem(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
