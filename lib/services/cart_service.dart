import 'package:dio/dio.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';

class CartService {
  final DioClient _client = DioClient.instance;

  Future<ApiResponse<List<dynamic>>> getCart() async {
    try {
      final response = await _client.get('/cart/');
      if (response.statusCode == 200) {
        return ApiResponse.success(response.data);
      }
      return ApiResponse.error('Erreur lors de la récupération du panier');
    } on DioException catch (e) {
      return ApiResponse.error(e.message ?? 'Erreur réseau');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<dynamic>> addToCart(String productId, int quantity) async {
    try {
      final response = await _client.post(
        '/cart/',
        data: {
          'product_id': productId,
          'quantity': quantity,
        },
      );

      if (response.statusCode == 200) {
        return ApiResponse.success(response.data);
      }
      return ApiResponse.error('Erreur lors de l\'ajout au panier');
    } on DioException catch (e) {
      return ApiResponse.error(e.message ?? 'Erreur réseau');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<void>> removeFromCart(String itemId) async {
    try {
      final response = await _client.delete('/cart/$itemId');
      if (response.statusCode == 200) {
        return ApiResponse.success(null);
      }
      return ApiResponse.error('Erreur lors de la suppression');
    } on DioException catch (e) {
      return ApiResponse.error(e.message ?? 'Erreur réseau');
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }
}
