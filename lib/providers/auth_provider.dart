import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:market_piece_new/core/constants/app_constants.dart';
import 'package:market_piece_new/models/user_model.dart';
import 'package:market_piece_new/models/auth_token_model.dart';
import 'package:market_piece_new/services/auth_service.dart';

/// Provider pour gérer l'état d'authentification
class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _user;
  bool _isLoading = false;
  bool _isLoggedIn = false;
  String? _errorMessage;

  // ── Getters ──
  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  String? get errorMessage => _errorMessage;
  String get userRole => _user?.role ?? '';

  /// Initialiser l'état auth depuis le stockage local
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(AppConstants.isLoggedInKey) ?? false;

    if (_isLoggedIn) {
      await loadProfile();
    }
    notifyListeners();
  }

  /// Connexion
  Future<bool> login({required String email, required String password}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _authService.login(email: email, password: password);

    if (response.success && response.data != null) {
      await _saveToken(response.data!);
      await loadProfile();
      _isLoggedIn = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.message;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Inscription
  Future<bool> register({
    required String email,
    required String password,
    String role = 'user',
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final response = await _authService.register(
      email: email,
      password: password,
      role: role,
    );

    if (response.success && response.data != null) {
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.message;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Charger le profil utilisateur
  Future<void> loadProfile() async {
    final response = await _authService.getProfile();
    if (response.success && response.data != null) {
      _user = response.data;
      notifyListeners();
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.remove(AppConstants.refreshTokenKey);
    await prefs.setBool(AppConstants.isLoggedInKey, false);
    await prefs.remove(AppConstants.userRoleKey);
    await prefs.remove(AppConstants.userEmailKey);

    _user = null;
    _isLoggedIn = false;
    _errorMessage = null;
    notifyListeners();
  }

  /// Sauvegarder le token en local
  Future<void> _saveToken(AuthTokenModel token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.tokenKey, token.accessToken);
    if (token.refreshToken != null) {
      await prefs.setString(AppConstants.refreshTokenKey, token.refreshToken!);
    }
    await prefs.setBool(AppConstants.isLoggedInKey, true);
  }

  /// Effacer l'erreur
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
