# Architecture de l'Application Bougaho

Ce document décrit l'architecture technique de l'application Bougaho.

## 📐 Vue d'Ensemble

L'application suit une **architecture en couches** avec une séparation claire des responsabilités :

```
┌─────────────────────────────────────┐
│         Presentation Layer          │
│    (Screens, Widgets, UI Logic)     │
├─────────────────────────────────────┤
│        Business Logic Layer         │
│      (Providers, Use Cases)         │
├─────────────────────────────────────┤
│          Data Layer                 │
│   (Repositories, Data Sources)      │
├─────────────────────────────────────┤
│         Core Layer                  │
│  (Services, Utils, Constants)       │
└─────────────────────────────────────┘
```

## 🏗️ Structure des Dossiers

```
lib/
├── core/                           # Fonctionnalités partagées
│   ├── routes/                     # Configuration de navigation
│   │   └── app_router.dart         # Routes GoRouter
│   ├── services/                   # Services globaux
│   │   └── storage_service.dart    # Stockage local (Hive)
│   ├── theme/                      # Thème de l'application
│   │   ├── app_theme.dart          # Configuration du thème
│   │   └── app_colors.dart         # Palette de couleurs
│   └── widgets/                    # Widgets réutilisables
│       ├── gradient_button.dart
│       └── gradient_card.dart
│
├── features/                       # Fonctionnalités par domaine
│   ├── onboarding/                 # Onboarding adaptatif
│   │   ├── providers/
│   │   │   └── onboarding_provider.dart
│   │   └── screens/
│   │       ├── splash_screen.dart
│   │       ├── onboarding_screen.dart
│   │       ├── user_type_selection_screen.dart
│   │       └── profile_setup_screen.dart
│   │
│   ├── auth/                       # Authentification
│   │   ├── providers/
│   │   │   └── auth_provider.dart
│   │   └── screens/
│   │       ├── login_screen.dart
│   │       └── register_screen.dart
│   │
│   ├── home/                       # Écran d'accueil
│   │   ├── providers/
│   │   │   └── home_provider.dart
│   │   └── screens/
│   │       └── home_screen.dart
│   │
│   ├── diagnostic/                 # Diagnostic véhicule
│   │   ├── providers/
│   │   │   └── diagnostic_provider.dart
│   │   └── screens/
│   │       ├── diagnostic_screen.dart
│   │       └── diagnostic_result_screen.dart
│   │
│   ├── services/                   # Services automobiles
│   │   ├── providers/
│   │   │   └── services_provider.dart
│   │   └── screens/
│   │       ├── services_screen.dart
│   │       ├── mechanic_detail_screen.dart
│   │       ├── breakdown_screen.dart
│   │       └── wash_screen.dart
│   │
│   ├── marketplace/                # Marketplace
│   │   ├── providers/
│   │   │   └── marketplace_provider.dart
│   │   └── screens/
│   │       ├── marketplace_screen.dart
│   │       ├── product_detail_screen.dart
│   │       └── create_listing_screen.dart
│   │
│   ├── account/                    # Compte utilisateur
│   │   ├── providers/
│   │   │   └── account_provider.dart
│   │   └── screens/
│   │       ├── account_screen.dart
│   │       ├── settings_screen.dart
│   │       └── history_screen.dart
│   │
│   └── main/                       # Navigation principale
│       └── main_screen.dart        # Bottom navigation
│
└── main.dart                       # Point d'entrée
```

## 🔄 Flux de Données

### Pattern Provider (State Management)

```
┌──────────┐      ┌──────────┐      ┌──────────┐
│  Widget  │─────▶│ Provider │─────▶│ Service  │
│ (Screen) │      │ (Logic)  │      │  (Data)  │
└──────────┘      └──────────┘      └──────────┘
     ▲                  │                  │
     │                  │                  │
     └──────────────────┴──────────────────┘
            notifyListeners()
```

### Exemple de Flux

1. **User Action** : L'utilisateur clique sur "Lancer le diagnostic"
2. **Widget** : `DiagnosticScreen` appelle `provider.runDiagnostic()`
3. **Provider** : `DiagnosticProvider` traite la logique métier
4. **Service** : Appel API ou calcul local
5. **Update** : `notifyListeners()` met à jour l'UI
6. **Render** : Le widget se reconstruit avec les nouvelles données

## 🎨 Design System

### Composants Réutilisables

#### GradientButton
```dart
GradientButton(
  text: 'Confirmer',
  icon: Icons.check,
  gradient: AppColors.primaryGradient,
  onPressed: () {},
)
```

#### GradientCard
```dart
GradientCard(
  gradient: AppColors.primaryGradient,
  child: Text('Contenu'),
  onTap: () {},
)
```

#### ElevatedCard
```dart
ElevatedCard(
  padding: EdgeInsets.all(20),
  child: Column(...),
)
```

### Thème

Le thème est centralisé dans `AppTheme` avec :
- **Typographie** : Google Fonts (Poppins, Inter)
- **Couleurs** : Dégradés personnalisés
- **Composants** : Styles cohérents pour tous les widgets

## 🔐 Gestion de l'État

### Provider Pattern

Chaque feature a son propre Provider :

```dart
class DiagnosticProvider extends ChangeNotifier {
  // État
  bool _isLoading = false;
  Map<String, dynamic>? _currentDiagnostic;
  
  // Getters
  bool get isLoading => _isLoading;
  
  // Actions
  Future<void> runDiagnostic() async {
    _isLoading = true;
    notifyListeners();
    
    // Logique métier
    
    _isLoading = false;
    notifyListeners();
  }
}
```

### Utilisation dans les Widgets

```dart
Consumer<DiagnosticProvider>(
  builder: (context, provider, child) {
    if (provider.isLoading) {
      return CircularProgressIndicator();
    }
    return YourWidget();
  },
)
```

## 🗺️ Navigation

### GoRouter Configuration

```dart
GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => MainScreen(),
    ),
    // ... autres routes
  ],
)
```

### Navigation Programmatique

```dart
// Navigation simple
context.go('/home');

// Navigation avec paramètres
context.go('/product-detail', extra: productId);

// Retour
context.pop();
```

## 💾 Stockage Local

### Hive (NoSQL)

```dart
// Initialisation
await Hive.initFlutter();
await StorageService.init();

// Sauvegarde
await StorageService.saveUserData('key', value);

// Lecture
final value = StorageService.getUserData('key');

// Suppression
await StorageService.deleteUserData('key');
```

### Types de Données Stockées

- **User Box** : Données utilisateur (profil, préférences)
- **Settings Box** : Paramètres de l'application
- **Cache Box** : Données temporaires

## 🌐 API & Réseau

### Structure (À implémenter)

```dart
class ApiService {
  final Dio _dio = Dio();
  
  Future<Response> get(String endpoint) async {
    return await _dio.get('$baseUrl$endpoint');
  }
  
  Future<Response> post(String endpoint, Map data) async {
    return await _dio.post('$baseUrl$endpoint', data: data);
  }
}
```

### Gestion des Erreurs

```dart
try {
  final response = await apiService.get('/endpoint');
  return response.data;
} on DioException catch (e) {
  if (e.type == DioExceptionType.connectionTimeout) {
    throw NetworkException('Timeout');
  }
  throw ServerException(e.message);
}
```

## 🔔 Notifications

### Firebase Cloud Messaging

```dart
// Initialisation
await Firebase.initializeApp();
FirebaseMessaging messaging = FirebaseMessaging.instance;

// Demander la permission
await messaging.requestPermission();

// Écouter les messages
FirebaseMessaging.onMessage.listen((RemoteMessage message) {
  // Afficher notification locale
});
```

## 🧪 Tests

### Structure des Tests

```
test/
├── unit/                   # Tests unitaires
│   ├── providers/
│   └── services/
├── widget/                 # Tests de widgets
│   └── screens/
└── integration/            # Tests d'intégration
    └── flows/
```

### Exemple de Test

```dart
void main() {
  group('DiagnosticProvider', () {
    test('should run diagnostic successfully', () async {
      final provider = DiagnosticProvider();
      
      await provider.runDiagnostic();
      
      expect(provider.isLoading, false);
      expect(provider.currentDiagnostic, isNotNull);
    });
  });
}
```

## 🚀 Performance

### Optimisations

1. **Lazy Loading** : Chargement à la demande
2. **Caching** : Mise en cache des données
3. **Image Optimization** : `CachedNetworkImage`
4. **List Optimization** : `ListView.builder` pour grandes listes
5. **Const Constructors** : Widgets constants quand possible

### Monitoring

```dart
// Performance overlay
MaterialApp(
  showPerformanceOverlay: true,
  // ...
)
```

## 🔒 Sécurité

### Bonnes Pratiques

1. **Tokens** : Stockage sécurisé avec `flutter_secure_storage`
2. **API Keys** : Variables d'environnement
3. **Validation** : Validation côté client et serveur
4. **HTTPS** : Toutes les communications en HTTPS
5. **Permissions** : Demande uniquement les permissions nécessaires

## 📱 Responsive Design

### Breakpoints

```dart
class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
}
```

### Utilisation

```dart
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth < Breakpoints.mobile) {
      return MobileLayout();
    }
    return TabletLayout();
  },
)
```

## 🔄 CI/CD (À implémenter)

### GitHub Actions

```yaml
name: Flutter CI
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
```

## 📊 Analytics (À implémenter)

### Firebase Analytics

```dart
FirebaseAnalytics analytics = FirebaseAnalytics.instance;

// Log event
await analytics.logEvent(
  name: 'diagnostic_completed',
  parameters: {'vehicle_brand': 'Renault'},
);
```

## 🌍 Internationalisation (Futur)

### Structure

```
lib/
└── l10n/
    ├── app_en.arb
    ├── app_fr.arb
    └── app_es.arb
```

---

**Cette architecture est conçue pour être scalable, maintenable et performante.**
