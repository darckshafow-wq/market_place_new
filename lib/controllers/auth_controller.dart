import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:market_piece_new/services/auth_service.dart';
import 'package:market_piece_new/core/constants/app_constants.dart';
import 'package:market_piece_new/models/user_model.dart';

/// Contrôleur d'authentification — connecté au vrai backend FastAPI
class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _error;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;

  /// Connexion via le backend FastAPI /auth/login
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final response = await _authService.login(email: email, password: password);

    if (response.success && response.data != null) {
      // Sauvegarder le token JWT
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.tokenKey, response.data!.accessToken);
      await prefs.setBool(AppConstants.isLoggedInKey, true);

      // Récupérer le profil utilisateur
      final profileResponse = await _authService.getProfile();
      if (profileResponse.success && profileResponse.data != null) {
        _currentUser = profileResponse.data;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _error = response.message ?? 'Identifiants incorrects';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Inscription via le backend FastAPI /auth/signup
  Future<bool> register({
    required String email,
    required String password,
    String role = 'client',
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final response = await _authService.register(
      email: email,
      password: password,
      role: role,
    );

    if (response.success) {
      // Auto-login après inscription réussie
      return await login(email, password);
    } else {
      _error = response.message ?? 'Erreur lors de l\'inscription';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Restaurer la session si un token existe en local
  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.tokenKey);
    final isLoggedIn = prefs.getBool(AppConstants.isLoggedInKey) ?? false;

    if (isLoggedIn && token != null && token.isNotEmpty) {
      final profileResponse = await _authService.getProfile();
      if (profileResponse.success && profileResponse.data != null) {
        _currentUser = profileResponse.data;
        notifyListeners();
      } else {
        // Token invalide ou expiré
        await logout();
      }
    }
  }

  /// Déconnexion
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
    await prefs.setBool(AppConstants.isLoggedInKey, false);
    _currentUser = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
