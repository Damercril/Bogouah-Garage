import 'package:flutter/material.dart';

class ServicesProvider extends ChangeNotifier {
  bool _isLoading = false;
  List<Map<String, dynamic>> _mechanics = [];
  List<Map<String, dynamic>> _washServices = [];
  List<Map<String, dynamic>> _breakdownServices = [];
  
  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get mechanics => _mechanics;
  List<Map<String, dynamic>> get washServices => _washServices;
  List<Map<String, dynamic>> get breakdownServices => _breakdownServices;
  
  ServicesProvider() {
    _loadServices();
  }
  
  Future<void> _loadServices() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _mechanics = [
      {
        'id': '1',
        'name': 'Garage Central',
        'rating': 4.8,
        'reviews': 156,
        'distance': '2.3 km',
        'specialties': ['Mécanique', 'Électricité', 'Carrosserie'],
        'image': 'assets/images/garage1.jpg',
        'address': '123 Rue de la République, Paris',
        'phone': '+33 1 23 45 67 89',
        'hours': 'Lun-Ven: 8h-18h, Sam: 9h-12h',
        'priceRange': '€€',
      },
      {
        'id': '2',
        'name': 'Auto Expert',
        'rating': 4.6,
        'reviews': 98,
        'distance': '3.7 km',
        'specialties': ['Mécanique', 'Diagnostic'],
        'image': 'assets/images/garage2.jpg',
        'address': '456 Avenue des Champs, Paris',
        'phone': '+33 1 98 76 54 32',
        'hours': 'Lun-Sam: 8h-19h',
        'priceRange': '€€€',
      },
    ];
    
    _washServices = [
      {
        'id': '1',
        'name': 'Clean Auto Premium',
        'rating': 4.9,
        'reviews': 234,
        'distance': '1.5 km',
        'services': ['Lavage Standard', 'Lavage Premium', 'Nettoyage intérieur'],
        'image': 'assets/images/wash1.jpg',
        'prices': {
          'standard': '15€',
          'premium': '35€',
          'interior': '25€',
        },
      },
      {
        'id': '2',
        'name': 'Wash Express',
        'rating': 4.5,
        'reviews': 187,
        'distance': '2.8 km',
        'services': ['Lavage rapide', 'Lavage complet'],
        'image': 'assets/images/wash2.jpg',
        'prices': {
          'quick': '10€',
          'complete': '25€',
        },
      },
    ];
    
    _breakdownServices = [
      {
        'id': '1',
        'name': 'Dépannage 24/7',
        'rating': 4.7,
        'reviews': 312,
        'responseTime': '15-30 min',
        'coverage': 'Île-de-France',
        'services': ['Remorquage', 'Dépannage sur place', 'Batterie'],
        'phone': '+33 6 12 34 56 78',
        'available24h': true,
      },
      {
        'id': '2',
        'name': 'SOS Auto',
        'rating': 4.6,
        'reviews': 198,
        'responseTime': '20-40 min',
        'coverage': 'Paris et banlieue',
        'services': ['Remorquage', 'Dépannage'],
        'phone': '+33 6 98 76 54 32',
        'available24h': true,
      },
    ];
    
    _isLoading = false;
    notifyListeners();
  }
  
  Future<void> refresh() async {
    await _loadServices();
  }
  
  Map<String, dynamic>? getMechanicById(String id) {
    try {
      return _mechanics.firstWhere((m) => m['id'] == id);
    } catch (e) {
      return null;
    }
  }
}

