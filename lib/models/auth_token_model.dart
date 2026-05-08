/// Modèle pour les tokens d'authentification
class AuthTokenModel {
  final String accessToken;
  final String? refreshToken;
  final String tokenType;

  AuthTokenModel({
    required this.accessToken,
    this.refreshToken,
    this.tokenType = 'Bearer',
  });

  factory AuthTokenModel.fromJson(Map<String, dynamic> json) {
    return AuthTokenModel(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String?,
      tokenType: json['token_type'] as String? ?? 'Bearer',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'token_type': tokenType,
    };
  }
}
