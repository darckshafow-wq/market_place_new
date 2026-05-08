import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';
import 'package:market_piece_new/models/subscription_model.dart';

/// Service API pour les souscriptions
class SubscriptionService {
  final DioClient _client = DioClient.instance;

  /// Récupérer la souscription d'une agence
  Future<ApiResponse<SubscriptionModel>> getSubscription(String agencyId) async {
    try {
      final response = await _client.get('${ApiConstants.subscriptions}/$agencyId');
      final sub = SubscriptionModel.fromJson(response.data);
      return ApiResponse.success(sub);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Créer une souscription
  Future<ApiResponse<SubscriptionModel>> createSubscription({
    required String agencyId,
    required String plan,
  }) async {
    try {
      final response = await _client.post(
        ApiConstants.subscriptionCreate,
        data: {'agency_id': agencyId, 'plan': plan},
      );
      final sub = SubscriptionModel.fromJson(response.data);
      return ApiResponse.success(sub);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de création',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Mettre à jour une souscription
  Future<ApiResponse<SubscriptionModel>> updateSubscription({
    required String agencyId,
    required String plan,
  }) async {
    try {
      final response = await _client.put(
        '${ApiConstants.subscriptionUpdate}/$agencyId',
        data: {'plan': plan},
      );
      final sub = SubscriptionModel.fromJson(response.data);
      return ApiResponse.success(sub);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de mise à jour',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
