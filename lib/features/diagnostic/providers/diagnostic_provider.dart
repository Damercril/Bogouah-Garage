import 'package:flutter/material.dart';

class DiagnosticProvider extends ChangeNotifier {
  bool _isLoading = false;
  Map<String, dynamic>? _currentDiagnostic;
  List<Map<String, dynamic>> _diagnosticHistory = [];
  
  // Form data
  String _brand = '';
  String _model = '';
  String _year = '';
  String _mileage = '';
  List<String> _symptoms = [];
  
  bool get isLoading => _isLoading;
  Map<String, dynamic>? get currentDiagnostic => _currentDiagnostic;
  List<Map<String, dynamic>> get diagnosticHistory => _diagnosticHistory;
  
  String get brand => _brand;
  String get model => _model;
  String get year => _year;
  String get mileage => _mileage;
  List<String> get symptoms => _symptoms;
  
  void setBrand(String value) {
    _brand = value;
    notifyListeners();
  }
  
  void setModel(String value) {
    _model = value;
    notifyListeners();
  }
  
  void setYear(String value) {
    _year = value;
    notifyListeners();
  }
  
  void setMileage(String value) {
    _mileage = value;
    notifyListeners();
  }
  
  void addSymptom(String symptom) {
    if (!_symptoms.contains(symptom)) {
      _symptoms.add(symptom);
      notifyListeners();
    }
  }
  
  void removeSymptom(String symptom) {
    _symptoms.remove(symptom);
    notifyListeners();
  }
  
  Future<Map<String, dynamic>> runDiagnostic() async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate diagnostic analysis
    await Future.delayed(const Duration(seconds: 2));
    
    final result = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'date': DateTime.now().toIso8601String(),
      'brand': _brand,
      'model': _model,
      'year': _year,
      'mileage': _mileage,
      'symptoms': List<String>.from(_symptoms),
      'issues': _analyzeSymptoms(),
      'recommendations': _getRecommendations(),
      'urgency': _calculateUrgency(),
    };
    
    _currentDiagnostic = result;
    _diagnosticHistory.insert(0, result);
    
    _isLoading = false;
    notifyListeners();
    
    return result;
  }
  
  List<Map<String, dynamic>> _analyzeSymptoms() {
    final issues = <Map<String, dynamic>>[];
    
    if (_symptoms.contains('Bruit moteur')) {
      issues.add({
        'title': 'Problème moteur détecté',
        'description': 'Des bruits anormaux peuvent indiquer un problème de courroie ou de roulement',
        'severity': 'high',
      });
    }
    
    if (_symptoms.contains('Voyant moteur')) {
      issues.add({
        'title': 'Voyant moteur allumé',
        'description': 'Nécessite un diagnostic électronique approfondi',
        'severity': 'high',
      });
    }
    
    if (_symptoms.contains('Fumée échappement')) {
      issues.add({
        'title': 'Fumée anormale',
        'description': 'Peut indiquer une consommation d\'huile ou un problème de combustion',
        'severity': 'medium',
      });
    }
    
    if (issues.isEmpty) {
      issues.add({
        'title': 'Aucun problème majeur détecté',
        'description': 'Votre véhicule semble en bon état',
        'severity': 'low',
      });
    }
    
    return issues;
  }
  
  List<Map<String, dynamic>> _getRecommendations() {
    return [
      {
        'title': 'Diagnostic complet',
        'description': 'Faites vérifier votre véhicule par un professionnel',
        'type': 'mechanic',
        'estimatedCost': '50-100€',
      },
      {
        'title': 'Vidange moteur',
        'description': 'Recommandée tous les 15 000 km',
        'type': 'maintenance',
        'estimatedCost': '70-120€',
      },
    ];
  }
  
  String _calculateUrgency() {
    if (_symptoms.contains('Voyant moteur') || _symptoms.contains('Bruit moteur')) {
      return 'high';
    } else if (_symptoms.contains('Fumée échappement')) {
      return 'medium';
    }
    return 'low';
  }
  
  void reset() {
    _brand = '';
    _model = '';
    _year = '';
    _mileage = '';
    _symptoms = [];
    _currentDiagnostic = null;
    notifyListeners();
  }
}

