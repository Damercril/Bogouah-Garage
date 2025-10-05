import 'package:flutter/material.dart';

class MarketplaceProvider extends ChangeNotifier {
  bool _isLoading = false;
  List<Map<String, dynamic>> _vehicles = [];
  List<Map<String, dynamic>> _parts = [];
  String _searchQuery = '';
  String _selectedCategory = 'all';
  
  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get vehicles => _vehicles;
  List<Map<String, dynamic>> get parts => _parts;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  
  MarketplaceProvider() {
    _loadListings();
  }
  
  Future<void> _loadListings() async {
    _isLoading = true;
    notifyListeners();
    
    await Future.delayed(const Duration(seconds: 1));
    
    _vehicles = [
      {
        'id': '1',
        'title': 'Renault Clio 2020',
        'price': '12,500€',
        'year': '2020',
        'mileage': '45,000 km',
        'location': 'Paris',
        'images': ['assets/images/car1.jpg'],
        'seller': 'Jean Dupont',
        'description': 'Excellent état, première main',
        'type': 'vehicle',
      },
      {
        'id': '2',
        'title': 'Peugeot 308 2019',
        'price': '15,800€',
        'year': '2019',
        'mileage': '62,000 km',
        'location': 'Lyon',
        'images': ['assets/images/car2.jpg'],
        'seller': 'Marie Martin',
        'description': 'Toutes options, entretien complet',
        'type': 'vehicle',
      },
    ];
    
    _parts = [
      {
        'id': '1',
        'title': 'Phares LED Renault',
        'price': '150€',
        'condition': 'Neuf',
        'location': 'Paris',
        'images': ['assets/images/part1.jpg'],
        'seller': 'Auto Parts Pro',
        'description': 'Compatible Clio 4 et 5',
        'type': 'part',
      },
      {
        'id': '2',
        'title': 'Jantes Alu 17"',
        'price': '400€',
        'condition': 'Occasion',
        'location': 'Marseille',
        'images': ['assets/images/part2.jpg'],
        'seller': 'Pierre Dubois',
        'description': 'Bon état, 4 jantes',
        'type': 'part',
      },
    ];
    
    _isLoading = false;
    notifyListeners();
  }
  
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
  
  List<Map<String, dynamic>> getFilteredListings() {
    List<Map<String, dynamic>> allListings = [..._vehicles, ..._parts];
    
    if (_selectedCategory != 'all') {
      allListings = allListings.where((item) => item['type'] == _selectedCategory).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      allListings = allListings.where((item) {
        final title = item['title'].toString().toLowerCase();
        final query = _searchQuery.toLowerCase();
        return title.contains(query);
      }).toList();
    }
    
    return allListings;
  }
  
  Future<void> refresh() async {
    await _loadListings();
  }
}

