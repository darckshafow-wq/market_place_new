import 'package:flutter/material.dart';
import 'package:market_piece_new/models/product_model.dart';
import 'package:market_piece_new/services/product_service.dart';

/// Provider pour gérer l'état du catalogue produits
class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  List<ProductModel> _products = [];
  List<ProductModel> _searchResults = [];
  List<String> _categories = [];
  ProductModel? _selectedProduct;
  bool _isLoading = false;
  String? _errorMessage;
  String? _selectedCategory;
  int _currentPage = 1;
  bool _hasMore = true;

  // ── Getters ──
  List<ProductModel> get products => _products;
  List<ProductModel> get searchResults => _searchResults;
  List<String> get categories => _categories;
  ProductModel? get selectedProduct => _selectedProduct;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get selectedCategory => _selectedCategory;
  bool get hasMore => _hasMore;

  /// Charger les produits (avec pagination)
  Future<void> loadProducts({bool refresh = false}) async {
    if (_isLoading) return;

    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _products.clear();
    }

    if (!_hasMore) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _productService.getProducts(
      page: _currentPage,
      category: _selectedCategory,
    );

    if (response.success && response.data != null) {
      if (response.data!.isEmpty) {
        _hasMore = false;
      } else {
        _products.addAll(response.data!);
        _currentPage++;
      }
    } else {
      _errorMessage = response.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Charger le détail d'un produit
  Future<void> loadProductDetail(String id) async {
    _isLoading = true;
    notifyListeners();

    final response = await _productService.getProductById(id);

    if (response.success && response.data != null) {
      _selectedProduct = response.data;
    } else {
      _errorMessage = response.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Rechercher des produits
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      _searchResults.clear();
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    final response = await _productService.searchProducts(query);

    if (response.success && response.data != null) {
      _searchResults = response.data!;
    } else {
      _errorMessage = response.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Charger les catégories
  Future<void> loadCategories() async {
    final response = await _productService.getCategories();
    if (response.success && response.data != null) {
      _categories = response.data!;
      notifyListeners();
    }
  }

  /// Filtrer par catégorie
  void setCategory(String? category) {
    _selectedCategory = category;
    loadProducts(refresh: true);
  }

  /// Effacer la sélection
  void clearSelection() {
    _selectedProduct = null;
    notifyListeners();
  }

  /// Effacer l'erreur
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
