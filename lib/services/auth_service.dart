import 'package:dio/dio.dart';
import 'package:market_piece_new/core/constants/api_constants.dart';
import 'package:market_piece_new/core/network/dio_client.dart';
import 'package:market_piece_new/core/network/api_response.dart';
import 'package:market_piece_new/models/auth_token_model.dart';
import 'package:market_piece_new/models/user_model.dart';

/// Service API pour l'authentification
class AuthService {
  final DioClient _client = DioClient.instance;

  /// Connexion
  Future<ApiResponse<AuthTokenModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );
      final token = AuthTokenModel.fromJson(response.data);
      return ApiResponse.success(token);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur de connexion',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Inscription
  Future<ApiResponse<UserModel>> register({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await _client.post(
        ApiConstants.register,
        data: {'email': email, 'password': password, 'role': role},
      );
      final user = UserModel.fromJson(response.data);
      return ApiResponse.success(user);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur d\'inscription',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Récupérer le rôle de l'utilisateur
  Future<ApiResponse<String>> getUserRole() async {
    try {
      final response = await _client.get(ApiConstants.userRole);
      return ApiResponse.success(response.data['role'] as String);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur',
        statusCode: e.response?.statusCode,
      );
    }
  }

  /// Récupérer le profil
  Future<ApiResponse<UserModel>> getProfile() async {
    try {
      final response = await _client.get(ApiConstants.userProfile);
      final user = UserModel.fromJson(response.data);
      return ApiResponse.success(user);
    } on DioException catch (e) {
      return ApiResponse.error(
        e.response?.data?['detail'] ?? 'Erreur',
        statusCode: e.response?.statusCode,
      );
    }
  }
}
