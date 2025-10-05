import 'package:flutter/material.dart';
import '../../../core/services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String? _errorMessage;
  Map<String, dynamic>? _userData;
  
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get userData => _userData;
  
  AuthProvider() {
    _checkAuthStatus();
  }
  
  Future<void> _checkAuthStatus() async {
    final token = StorageService.getAuthToken();
    _isAuthenticated = token != null;
    notifyListeners();
  }
  
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock authentication
      if (email.isNotEmpty && password.length >= 6) {
        await StorageService.setAuthToken('mock_token_${DateTime.now().millisecondsSinceEpoch}');
        _userData = {
          'email': email,
          'name': 'Utilisateur',
          'userType': StorageService.getUserType() ?? 'client',
        };
        _isAuthenticated = true;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Email ou mot de passe incorrect';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Une erreur est survenue';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock registration
      if (email.isNotEmpty && password.length >= 6 && name.isNotEmpty) {
        await StorageService.setAuthToken('mock_token_${DateTime.now().millisecondsSinceEpoch}');
        _userData = {
          'email': email,
          'name': name,
          'userType': StorageService.getUserType() ?? 'client',
        };
        _isAuthenticated = true;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Veuillez remplir tous les champs correctement';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Une erreur est survenue';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  Future<void> logout() async {
    await StorageService.clearAuthToken();
    _isAuthenticated = false;
    _userData = null;
    notifyListeners();
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

