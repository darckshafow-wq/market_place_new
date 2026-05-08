import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';
import 'package:market_piece_new/models/stand.dart';

/// Service API pour les stands
class StandService {
  final DioClient _client = DioClient.instance;

  /// Récupérer tous les stands
  Future<ApiResponse<List<Stand>>> getStands() async {
    try {
      final response = await _client.get(ApiConstants.stands);
      final stands = (response.data as List)
          .map((json) => Stand.fromJson(json))
          .toList();
      return ApiResponse.success(stands);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de chargement des stands',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Récupérer un stand par son ID
  Future<ApiResponse<Stand>> getStandById(String id) async {
    try {
      final response = await _client.get('${ApiConstants.standDetail}/$id');
      final stand = Stand.fromJson(response.data);
      return ApiResponse.success(stand);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Stand introuvable',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Créer un stand
  Future<ApiResponse<Stand>> createStand(Map<String, dynamic> data) async {
    try {
      final response = await _client.post(ApiConstants.stands, data: data);
      final stand = Stand.fromJson(response.data);
      return ApiResponse.success(stand);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de création du stand',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
