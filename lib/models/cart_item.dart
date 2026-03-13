import 'menu_item.dart';
import 'restaurant.dart';

class CartItem {
  final MenuItem menuItem;
  final Restaurant restaurant;
  int quantity;
  final String selectedPortion;
  final List<ExtraItem> selectedExtras;

  CartItem({
    required this.menuItem,
    required this.restaurant,
    this.quantity = 1,
    required this.selectedPortion,
    this.selectedExtras = const [],
  });

  double get totalPrice {
    final extrasTotal = selectedExtras.fold(0.0, (sum, e) => sum + e.price);
    return (menuItem.price + extrasTotal) * quantity;
  }
}
