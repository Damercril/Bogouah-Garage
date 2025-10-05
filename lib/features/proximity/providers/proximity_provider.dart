import 'package:flutter/material.dart';

class ProximityProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  // Méthode pour rafraîchir les données
  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();
    
    // Simulation d'un délai de chargement
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    notifyListeners();
  }
}
