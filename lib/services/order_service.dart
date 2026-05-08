import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';

/// Service API pour les commandes
class OrderService {
  final DioClient _client = DioClient.instance;

  /// Récupérer toutes les commandes de l'utilisateur
  Future<ApiResponse<List<dynamic>>> getOrders() async {
    try {
      final response = await _client.get(ApiConstants.orders);
      return ApiResponse.success(response.data as List);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de chargement des commandes',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Créer une commande
  Future<ApiResponse<dynamic>> createOrder(Map<String, dynamic> data) async {
    try {
      final response = await _client.post(ApiConstants.orders, data: data);
      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de création de la commande',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
