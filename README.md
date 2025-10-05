# Bougaho - Application Mobile de Services Automobiles

Une application Flutter moderne et élégante pour tous vos besoins automobiles : diagnostic, mécanique, dépannage, lavage et marketplace.

## 🎨 Design

L'application utilise un design moderne "bobo parisien" avec :
- **Dégradés de couleurs** élégants et sophistiqués
- **Navigation avec relief** et animations fluides
- **Interface intuitive** adaptée à tous les âges
- **Thème cohérent** avec des couleurs harmonieuses

### Palette de Couleurs

- **Primaire** : Violet profond (#6B4CE6) → Violet clair (#9B7EF5) → Rose lavande (#E8B4F8)
- **Secondaire** : Rose vif (#FF6B9D) → Corail (#FFA06B)
- **Accent** : Turquoise (#4ECDC4) → Vert menthe (#44A08D)

## ✨ Fonctionnalités

### 🚀 Onboarding Adaptatif
- Sélection du type d'utilisateur (Client, Mécanicien, Laverie, Dépanneur)
- Questions personnalisées selon le profil
- Configuration guidée du compte

### 🏠 Écran d'Accueil
- Raccourcis rapides vers les services principaux
- Bannières promotionnelles
- Historique des services récents
- Recherche rapide

### 🔍 Diagnostic Intelligent
- Formulaire de diagnostic guidé
- Analyse des symptômes
- Recommandations personnalisées
- Historique des diagnostics

### 🔧 Services
#### Mécanique & Électricité
- Liste des garages partenaires
- Notation et avis clients
- Prise de rendez-vous en 3 clics
- Géolocalisation et itinéraire

#### Dépannage d'Urgence
- Demande de dépannage en temps réel
- Suivi GPS du dépanneur
- Estimation du temps d'arrivée
- Communication directe

#### Lavage Auto
- Choix du type de lavage (Standard, Premium, Intérieur)
- Réservation avec calendrier
- Paiement intégré
- Historique des lavages

### 🛒 Marketplace
- Achat et vente de véhicules
- Pièces détachées
- Recherche et filtres avancés
- Messagerie sécurisée
- Gestion des annonces

### 👤 Compte Utilisateur
- Profil personnalisé
- Historique complet des services
- Factures et paiements
- Avis et évaluations
- Paramètres et préférences

## 🏗️ Architecture

```
lib/
├── core/
│   ├── routes/          # Navigation (GoRouter)
│   ├── services/        # Services (Storage, API)
│   ├── theme/           # Thème et couleurs
│   └── widgets/         # Widgets réutilisables
├── features/
│   ├── onboarding/      # Onboarding adaptatif
│   ├── auth/            # Authentification
│   ├── home/            # Écran d'accueil
│   ├── diagnostic/      # Diagnostic véhicule
│   ├── services/        # Services (Mécanique, Dépannage, Lavage)
│   ├── marketplace/     # Marketplace
│   └── account/         # Compte utilisateur
└── main.dart
```

### Pattern Utilisé
- **Provider** pour la gestion d'état
- **GoRouter** pour la navigation
- **Hive** pour le stockage local
- **Architecture en features** pour la scalabilité

## 📦 Dépendances Principales

```yaml
dependencies:
  # UI & Design
  google_fonts: ^6.1.0
  flutter_svg: ^2.0.9
  lottie: ^3.0.0
  
  # State Management
  provider: ^6.1.1
  
  # Navigation
  go_router: ^13.0.0
  
  # Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.2
  
  # Network
  dio: ^5.4.0
  
  # Maps & Location
  google_maps_flutter: ^2.5.0
  geolocator: ^10.1.0
  
  # Firebase
  firebase_core: ^2.24.2
  firebase_auth: ^4.15.3
  firebase_messaging: ^14.7.9
```

## 🚀 Installation

### Prérequis
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Android Studio / VS Code
- Un émulateur ou appareil physique

### Étapes

1. **Cloner le repository**
```bash
git clone https://github.com/votre-repo/bougaho.git
cd bougaho
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Générer les fichiers nécessaires**
```bash
flutter pub run build_runner build
```

4. **Lancer l'application**
```bash
flutter run
```

## 🔧 Configuration

### Firebase (Optionnel)
1. Créer un projet Firebase
2. Télécharger `google-services.json` (Android) et `GoogleService-Info.plist` (iOS)
3. Placer les fichiers dans les dossiers appropriés
4. Activer Authentication, Firestore et Cloud Messaging

### Google Maps (Optionnel)
1. Obtenir une clé API Google Maps
2. Ajouter la clé dans `AndroidManifest.xml` et `AppDelegate.swift`

## 📱 Captures d'écran

### Onboarding
- Écran de bienvenue avec animations
- Sélection du type d'utilisateur
- Configuration du profil

### Écrans Principaux
- Accueil avec raccourcis et promotions
- Diagnostic avec analyse intelligente
- Services avec géolocalisation
- Marketplace avec recherche avancée
- Compte utilisateur personnalisé

## 🎯 Roadmap

### Version 1.1
- [ ] Intégration Firebase complète
- [ ] Paiement en ligne (Stripe)
- [ ] Chat en temps réel
- [ ] Notifications push avancées

### Version 1.2
- [ ] Mode sombre
- [ ] Support multilingue
- [ ] Système de fidélité
- [ ] Recommandations IA

### Version 2.0
- [ ] Bougaho Pro (Application pour prestataires)
- [ ] Tableau de bord administrateur
- [ ] Gestion des commandes
- [ ] Statistiques avancées

## 🤝 Contribution

Les contributions sont les bienvenues ! Pour contribuer :

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👥 Équipe

- **Design** : Interface moderne et intuitive
- **Développement** : Architecture Flutter scalable
- **UX** : Expérience utilisateur optimisée

## 📞 Support

Pour toute question ou problème :
- Email : support@bougaho.com
- GitHub Issues : [Créer un ticket](https://github.com/votre-repo/bougaho/issues)

## 🙏 Remerciements

- Flutter & Dart Team
- Communauté open-source
- Tous les contributeurs

---

**Bougaho** - Votre assistant automobile tout-en-un 🚗✨
