import 'package:flutter/material.dart';
import 'package:market_piece_new/services/cart_service.dart';

class CartController extends ChangeNotifier {
  final CartService _cartService = CartService();

  List<dynamic> _items = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<dynamic> get items => _items;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  double get totalAmount {
    double total = 0;
    for (var item in _items) {
      final product = item['product'];
      if (product != null) {
        total += (product['price'] ?? 0) * (item['quantity'] ?? 1);
      }
    }
    return total;
  }

  int get itemCount {
    int count = 0;
    for (var item in _items) {
      count += (item['quantity'] as int? ?? 0);
    }
    return count;
  }

  Future<void> fetchCart() async {
    _isLoading = true;
    notifyListeners();

    final response = await _cartService.getCart();
    if (response.success && response.data != null) {
      _items = response.data!;
    } else {
      _errorMessage = response.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addToCart(String productId, int quantity) async {
    _isLoading = true;
    notifyListeners();

    final response = await _cartService.addToCart(productId, quantity);
    
    _isLoading = false;
    if (response.success) {
      await fetchCart(); // Refresh cart
      return true;
    } else {
      _errorMessage = response.message;
      notifyListeners();
      return false;
    }
  }

  Future<void> removeItem(String itemId) async {
    final response = await _cartService.removeFromCart(itemId);
    if (response.success) {
      _items.removeWhere((item) => item['id'] == itemId);
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
