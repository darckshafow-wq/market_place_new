/// Constantes globales de l'application MarketPiece
class AppConstants {
  AppConstants._();

  // ── App Info ──
  static const String appName = 'MarketPiece';
  static const String appVersion = '1.0.0';

  // ── Storage Keys (SharedPreferences) ──
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userRoleKey = 'user_role';
  static const String userEmailKey = 'user_email';
  static const String userIdKey = 'user_id';
  static const String isLoggedInKey = 'is_logged_in';
  static const String themeKey = 'app_theme';
  static const String localeKey = 'app_locale';

  // ── Pagination ──
  static const int defaultPageSize = 20;

  // ── Breakpoints responsive ──
  static const double mobileMaxWidth = 600;
  static const double tabletMaxWidth = 1024;

  // ── Rôles utilisateur ──
  static const String roleSuperAdmin = 'super_admin';
  static const String roleMarket = 'market';
  static const String roleUser = 'user';
}
