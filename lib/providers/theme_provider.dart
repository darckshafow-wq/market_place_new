import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:market_piece_new/core/constants/app_constants.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

/// Provider pour gérer le thème (light/dark)
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  ThemeData get currentTheme =>
      isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme;

  /// Charger le thème depuis le stockage local
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final themeName = prefs.getString(AppConstants.themeKey) ?? 'light';
    _themeMode = themeName == 'dark' ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  /// Basculer le thème
  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.themeKey,
      isDarkMode ? 'dark' : 'light',
    );
    notifyListeners();
  }

  /// Définir un thème spécifique
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.themeKey,
      mode == ThemeMode.dark ? 'dark' : 'light',
    );
    notifyListeners();
  }
}
