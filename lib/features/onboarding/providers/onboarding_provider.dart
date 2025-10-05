import 'package:flutter/material.dart';
import '../../../core/services/storage_service.dart';

enum UserType {
  client,
  mechanic,
  washService,
  breakdownService,
}

class OnboardingProvider extends ChangeNotifier {
  int _currentPage = 0;
  UserType? _selectedUserType;
  Map<String, dynamic> _profileData = {};
  
  int get currentPage => _currentPage;
  UserType? get selectedUserType => _selectedUserType;
  Map<String, dynamic> get profileData => _profileData;
  
  void setCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }
  
  void nextPage() {
    _currentPage++;
    notifyListeners();
  }
  
  void previousPage() {
    if (_currentPage > 0) {
      _currentPage--;
      notifyListeners();
    }
  }
  
  void selectUserType(UserType type) {
    _selectedUserType = type;
    notifyListeners();
  }
  
  void updateProfileData(String key, dynamic value) {
    _profileData[key] = value;
    notifyListeners();
  }
  
  void updateMultipleProfileData(Map<String, dynamic> data) {
    _profileData.addAll(data);
    notifyListeners();
  }
  
  Future<void> completeOnboarding() async {
    await StorageService.setOnboardingCompleted(true);
    if (_selectedUserType != null) {
      await StorageService.setUserType(_selectedUserType!.name);
    }
    // Save profile data
    for (var entry in _profileData.entries) {
      await StorageService.saveUserData(entry.key, entry.value);
    }
  }
  
  void reset() {
    _currentPage = 0;
    _selectedUserType = null;
    _profileData = {};
    notifyListeners();
  }
  
  String getUserTypeString() {
    switch (_selectedUserType) {
      case UserType.client:
        return 'Client';
      case UserType.mechanic:
        return 'Mécanicien';
      case UserType.washService:
        return 'Laverie';
      case UserType.breakdownService:
        return 'Dépanneur';
      default:
        return '';
    }
  }
  
  List<String> getQuestionsForUserType() {
    switch (_selectedUserType) {
      case UserType.client:
        return [
          'Quel type de véhicule possédez-vous ?',
          'Quelle est la marque de votre véhicule ?',
          'Quel est le modèle ?',
          'Année de fabrication ?',
          'Kilométrage actuel ?',
        ];
      case UserType.mechanic:
        return [
          'Nom de votre garage ?',
          'Adresse complète ?',
          'Spécialités (mécanique, électricité, carrosserie) ?',
          'Horaires d\'ouverture ?',
          'Numéro de SIRET ?',
        ];
      case UserType.washService:
        return [
          'Nom de votre laverie ?',
          'Adresse complète ?',
          'Types de lavage proposés ?',
          'Horaires d\'ouverture ?',
          'Tarifs moyens ?',
        ];
      case UserType.breakdownService:
        return [
          'Nom de votre service ?',
          'Zone d\'intervention ?',
          'Types de dépannage (voiture, moto, camion) ?',
          'Disponibilité 24/7 ?',
          'Numéro d\'urgence ?',
        ];
      default:
        return [];
    }
  }
}

