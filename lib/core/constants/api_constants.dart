import 'dart:io';
import 'package:flutter/foundation.dart';

/// Constantes API pour MarketPiece
class ApiConstants {
  ApiConstants._();

  // ── Configuration Réseau pour Debugging ──
  static const String _physicalDeviceIp = '10.0.2.2'; 
  static const bool _isPhysicalDevice = false;

  static String get baseUrl {
    if (kIsWeb) return 'http://127.0.0.1:8000';
    
    if (Platform.isAndroid) {
      if (_isPhysicalDevice) {
        return 'http://$_physicalDeviceIp:8000';
      }
      return 'http://10.0.2.2:8000';
    }
    
    return 'http://127.0.0.1:8000';
  }

  // ── Auth Endpoints ──
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String userRole = '/auth/role';

  // ── User Endpoints ──
  static const String userProfile = '/users/me';
  static const String updateProfile = '/users/me';
  static const String allUsers = '/users';

  // ── Subscription Endpoints ──
  static const String subscriptions = '/subscriptions';
  static const String subscriptionCreate = '/subscriptions/create';
  static const String subscriptionUpdate = '/subscriptions/update';

  // ── Catalog / Products ──
  static const String products = '/products';
  static const String productDetail = '/products'; // + /id
  static const String productSearch = '/products/search';
  static const String categories = '/products/categories';

  // ── Stands ──
  static const String stands = '/stands';
  static const String standDetail = '/stands'; // + /id

  // ── Orders ──
  static const String orders = '/orders';
  static const String orderDetail = '/orders'; // + /id

  // ── Payments ──
  static const String payments = '/payments';

  // ── Stats ──
  static const String globalStats = '/stats/global';
  static const String myRevenue = '/stats/revenue';

  // ── Timeouts ──
  static const int connectTimeout = 15000; // ms
  static const int receiveTimeout = 15000; // ms
}
