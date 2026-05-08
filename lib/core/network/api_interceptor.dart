import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:market_piece_new/core/constants/app_constants.dart';

/// Intercepteur pour injecter le token JWT et gérer les erreurs globales
class ApiInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Ajouter le token d'authentification si disponible
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.tokenKey);

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Gestion centralisée des erreurs
    switch (err.response?.statusCode) {
      case 401:
        // Token expiré → rediriger vers login
        _handleUnauthorized();
        break;
      case 403:
        // Accès interdit
        break;
      case 500:
        // Erreur serveur
        break;
    }
    handler.next(err);
  }

  void _handleUnauthorized() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.setBool(AppConstants.isLoggedInKey, false);
    // TODO: Naviguer vers la page de login
  }
}
