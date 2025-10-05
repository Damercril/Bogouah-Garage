import 'package:flutter/material.dart';
import '../../../core/services/storage_service.dart';

class AccountProvider extends ChangeNotifier {
  Map<String, dynamic> _userData = {};
  List<Map<String, dynamic>> _serviceHistory = [];
  List<Map<String, dynamic>> _favorites = [];
  bool _isLoading = false;
  
  Map<String, dynamic> get userData => _userData;
  List<Map<String, dynamic>> get serviceHistory => _serviceHistory;
  List<Map<String, dynamic>> get favorites => _favorites;
  bool get isLoading => _isLoading;
  
  AccountProvider() {
    _loadUserData();
  }
  
  Future<void> _loadUserData() async {
    _isLoading = true;
    notifyListeners();
    
    // Load from storage
    _userData = {
      'name': StorageService.getUserData('name') ?? 'Utilisateur',
      'email': StorageService.getUserData('email') ?? 'user@example.com',
      'phone': StorageService.getUserData('phone') ?? '+33 6 12 34 56 78',
      'userType': StorageService.getUserType() ?? 'client',
      'avatar': null,
    };
    
    // Load service history
    await Future.delayed(const Duration(milliseconds: 500));
    _serviceHistory = [
      {
        'id': '1',
        'type': 'Mécanique',
        'title': 'Vidange moteur',
        'date': '2024-03-15',
        'status': 'Terminé',
        'price': '75€',
        'provider': 'Garage Central',
      },
      {
        'id': '2',
        'type': 'Lavage',
        'title': 'Lavage complet',
        'date': '2024-03-10',
        'status': 'Terminé',
        'price': '35€',
        'provider': 'Clean Auto Premium',
      },
      {
        'id': '3',
        'type': 'Dépannage',
        'title': 'Batterie à plat',
        'date': '2024-02-28',
        'status': 'Terminé',
        'price': '50€',
        'provider': 'Dépannage 24/7',
      },
    ];
    
    _isLoading = false;
    notifyListeners();
  }
  
  Future<void> updateUserData(Map<String, dynamic> data) async {
    _userData.addAll(data);
    
    // Save to storage
    for (var entry in data.entries) {
      await StorageService.saveUserData(entry.key, entry.value);
    }
    
    notifyListeners();
  }
  
  void addToFavorites(Map<String, dynamic> item) {
    if (!_favorites.any((f) => f['id'] == item['id'])) {
      _favorites.add(item);
      notifyListeners();
    }
  }
  
  void removeFromFavorites(String id) {
    _favorites.removeWhere((f) => f['id'] == id);
    notifyListeners();
  }
  
  bool isFavorite(String id) {
    return _favorites.any((f) => f['id'] == id);
  }
  
  Future<void> refresh() async {
    await _loadUserData();
  }
}

