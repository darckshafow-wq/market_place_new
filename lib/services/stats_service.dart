import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';

class StatsService {
  final DioClient _client = DioClient.instance;

  Future<ApiResponse<Map<String, dynamic>>> getMyRevenue() async {
    try {
      final response = await _client.get(ApiConstants.myRevenue);
      return ApiResponse.success(Map<String, dynamic>.from(response.data));
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur lors de la récupération des revenus',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> getGlobalStats() async {
    try {
      final response = await _client.get(ApiConstants.globalStats);
      return ApiResponse.success(Map<String, dynamic>.from(response.data));
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur lors de la récupération des stats globales',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
