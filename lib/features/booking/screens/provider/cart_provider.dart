import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bikeshop/features/booking/screens/data/models/products.dart';

class CartNotifier extends StateNotifier<List<Product>> {
  CartNotifier() : super([]);

  void addToCart(Product product) {
    final index = state.indexWhere((p) => p.name == product.name);
    if (index >= 0) {
      // Increment quantity in cart
      final updated = [...state];
      updated[index].quantity++;
      state = updated;
    } else {
      // Add new product
      state = [...state, Product(product.name, product.type, product.image, product.price, 1)];
    }
  }

  void removeFromCart(Product product) {
    final index = state.indexWhere((p) => p.name == product.name);
    if (index >= 0) {
      final updated = [...state];
      if (updated[index].quantity > 1) {
        updated[index].quantity--;
      } else {
        updated.removeAt(index);
      }
      state = updated;
    }
  }

  double get totalPrice {
    return state.fold(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<Product>>(
  (ref) => CartNotifier(),
);
