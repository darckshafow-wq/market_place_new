import 'package:flutter/material.dart';
import 'package:market_piece_new/models/stand.dart';
import 'package:market_piece_new/services/stand_service.dart';

/// Contrôleur pour gérer les stands
class StandController extends ChangeNotifier {
  final StandService _standService = StandService();

  List<Stand> _stands = [];
  bool _isLoading = false;
  String? _error;

  List<Stand> get stands => _stands;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchStands() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final response = await _standService.getStands();
    
    if (response.success && response.data != null) {
      _stands = response.data!;
    } else {
      _error = response.message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<Stand?> getStandById(String id) async {
    final response = await _standService.getStandById(id);
    return response.data;
  }
}
