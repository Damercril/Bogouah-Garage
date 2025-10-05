import 'package:flutter/material.dart';

class HomeProvider extends ChangeNotifier {
  bool _isLoading = false;
  List<Map<String, dynamic>> _quickActions = [];
  List<Map<String, dynamic>> _promotions = [];
  List<Map<String, dynamic>> _recentServices = [];
  
  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get quickActions => _quickActions;
  List<Map<String, dynamic>> get promotions => _promotions;
  List<Map<String, dynamic>> get recentServices => _recentServices;
  
  HomeProvider() {
    _loadData();
  }
  
  Future<void> _loadData() async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _quickActions = [
      {
        'title': 'Dépannage',
        'icon': 'emergency',
        'color': 'breakdown',
        'route': '',
        'description': 'Service de dépannage d\'urgence',
      },
      {
        'title': 'Lavage',
        'icon': 'wash',
        'color': 'wash',
        'route': '',
        'description': 'Service de lavage automobile',
      },
      {
        'title': 'Rendez-vous',
        'icon': 'calendar',
        'color': 'mechanic',
        'route': '',
        'description': 'Prendre rendez-vous avec un garage',
      },
      {
        'title': 'Diagnostic',
        'icon': 'diagnostic',
        'color': 'primary',
        'route': '',
        'description': 'Diagnostic de votre véhicule',
      },
    ];
    
    _promotions = [
      {
        'title': 'Lavage Premium -20%',
        'description': 'Profitez de notre offre spéciale',
        'image': 'assets/images/promo1.jpg',
        'discount': '20%',
      },
      {
        'title': 'Révision complète',
        'description': 'À partir de 99€',
        'image': 'assets/images/promo2.jpg',
        'discount': '99€',
      },
    ];
    
    _recentServices = [
      {
        'title': 'Vidange moteur',
        'date': '15 Mars 2024',
        'status': 'Terminé',
        'price': '75€',
      },
      {
        'title': 'Lavage complet',
        'date': '10 Mars 2024',
        'status': 'Terminé',
        'price': '35€',
      },
    ];
    
    _isLoading = false;
    notifyListeners();
  }
  
  Future<void> refresh() async {
    await _loadData();
  }
}

