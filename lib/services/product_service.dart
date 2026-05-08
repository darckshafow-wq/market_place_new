import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';
import 'package:market_piece_new/models/product_model.dart';

/// Service API pour les produits / catalogue
class ProductService {
  final DioClient _client = DioClient.instance;

  /// Récupérer tous les produits
  Future<ApiResponse<List<ProductModel>>> getProducts({
    int page = 1,
    int limit = 20,
    String? category,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'limit': limit,
      };
      if (category != null) queryParams['category'] = category;

      final response = await _client.get(
        ApiConstants.products,
        queryParameters: queryParams,
      );

      final products = (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();

      return ApiResponse.success(products);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de chargement des produits',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Détail d'un produit
  Future<ApiResponse<ProductModel>> getProductById(String id) async {
    try {
      final response = await _client.get('${ApiConstants.productDetail}$id');
      final product = ProductModel.fromJson(response.data);
      return ApiResponse.success(product);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Produit introuvable',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Rechercher des produits
  Future<ApiResponse<List<ProductModel>>> searchProducts(String query) async {
    try {
      final response = await _client.get(
        ApiConstants.productSearch,
        queryParameters: {'q': query},
      );
      final products = (response.data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
      return ApiResponse.success(products);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de recherche',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Récupérer les catégories
  Future<ApiResponse<List<String>>> getCategories() async {
    try {
      final response = await _client.get(ApiConstants.categories);
      final categories = List<String>.from(response.data);
      return ApiResponse.success(categories);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
