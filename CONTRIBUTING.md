# Guide de Contribution - Bougaho

Merci de votre intérêt pour contribuer à Bougaho ! Ce guide vous aidera à démarrer.

## 🤝 Comment Contribuer

### Types de Contributions

Nous acceptons plusieurs types de contributions :

1. **Corrections de bugs** 🐛
2. **Nouvelles fonctionnalités** ✨
3. **Amélioration de la documentation** 📚
4. **Optimisation des performances** ⚡
5. **Tests** 🧪
6. **Design UI/UX** 🎨

## 🚀 Processus de Contribution

### 1. Fork & Clone

```bash
# Fork le repository sur GitHub
# Puis clonez votre fork
git clone https://github.com/votre-username/bougaho.git
cd bougaho

# Ajoutez le repository original comme remote
git remote add upstream https://github.com/original/bougaho.git
```

### 2. Créer une Branche

```bash
# Créez une branche pour votre contribution
git checkout -b feature/ma-nouvelle-fonctionnalite

# Ou pour un bug fix
git checkout -b fix/correction-du-bug
```

### 3. Développer

#### Standards de Code

**Dart/Flutter**
```dart
// ✅ BON
class UserProfile extends StatelessWidget {
  final String name;
  final String email;
  
  const UserProfile({
    super.key,
    required this.name,
    required this.email,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(name),
          Text(email),
        ],
      ),
    );
  }
}

// ❌ MAUVAIS
class userprofile extends StatelessWidget {
  String name;
  String email;
  
  userprofile(this.name, this.email);
  
  Widget build(context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(name),
          Text(email)
        ],
      ),
    );
  }
}
```

#### Conventions de Nommage

- **Classes** : `PascalCase` (ex: `UserProfile`)
- **Variables** : `camelCase` (ex: `userName`)
- **Constantes** : `camelCase` (ex: `maxRetries`)
- **Fichiers** : `snake_case` (ex: `user_profile.dart`)
- **Dossiers** : `snake_case` (ex: `user_profile/`)

#### Structure des Fichiers

```dart
// 1. Imports Flutter/Dart
import 'package:flutter/material.dart';

// 2. Imports de packages tiers
import 'package:provider/provider.dart';

// 3. Imports locaux
import '../../../core/theme/app_colors.dart';
import '../providers/user_provider.dart';

// 4. Code
class MyWidget extends StatelessWidget {
  // ...
}
```

### 4. Tests

#### Écrire des Tests

```dart
// test/features/auth/providers/auth_provider_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:bougaho/features/auth/providers/auth_provider.dart';

void main() {
  group('AuthProvider', () {
    late AuthProvider authProvider;
    
    setUp(() {
      authProvider = AuthProvider();
    });
    
    test('should login successfully with valid credentials', () async {
      // Arrange
      const email = 'test@example.com';
      const password = 'password123';
      
      // Act
      final result = await authProvider.login(email, password);
      
      // Assert
      expect(result, true);
      expect(authProvider.isAuthenticated, true);
    });
    
    test('should fail login with invalid credentials', () async {
      // Arrange
      const email = 'test@example.com';
      const password = 'wrong';
      
      // Act
      final result = await authProvider.login(email, password);
      
      // Assert
      expect(result, false);
      expect(authProvider.errorMessage, isNotNull);
    });
  });
}
```

#### Lancer les Tests

```bash
# Tous les tests
flutter test

# Tests spécifiques
flutter test test/features/auth/

# Avec coverage
flutter test --coverage
```

### 5. Commit

#### Convention de Commit

Nous utilisons [Conventional Commits](https://www.conventionalcommits.org/) :

```bash
# Format
<type>(<scope>): <description>

[corps optionnel]

[footer optionnel]
```

**Types** :
- `feat`: Nouvelle fonctionnalité
- `fix`: Correction de bug
- `docs`: Documentation
- `style`: Formatage, point-virgules manquants, etc.
- `refactor`: Refactoring du code
- `test`: Ajout de tests
- `chore`: Maintenance

**Exemples** :
```bash
feat(auth): add biometric authentication
fix(diagnostic): correct symptom analysis logic
docs(readme): update installation instructions
style(home): format code according to linter rules
refactor(services): extract API calls to separate service
test(marketplace): add unit tests for marketplace provider
chore(deps): update dependencies to latest versions
```

#### Faire un Commit

```bash
git add .
git commit -m "feat(auth): add biometric authentication"
```

### 6. Push & Pull Request

```bash
# Push vers votre fork
git push origin feature/ma-nouvelle-fonctionnalite
```

Puis créez une Pull Request sur GitHub avec :

**Titre** : Descriptif et clair
```
feat(auth): Add biometric authentication support
```

**Description** :
```markdown
## Description
Ajout de l'authentification biométrique (empreinte digitale et Face ID).

## Type de changement
- [x] Nouvelle fonctionnalité
- [ ] Correction de bug
- [ ] Breaking change
- [ ] Documentation

## Checklist
- [x] Mon code suit les conventions du projet
- [x] J'ai ajouté des tests
- [x] Tous les tests passent
- [x] J'ai mis à jour la documentation
- [x] Mon code ne génère pas de nouveaux warnings

## Screenshots (si applicable)
[Ajoutez des captures d'écran]

## Tests effectués
- [x] Test sur Android
- [x] Test sur iOS
- [x] Test sur émulateur
- [x] Test sur appareil physique
```

## 📋 Checklist Avant PR

- [ ] Le code compile sans erreur
- [ ] Tous les tests passent
- [ ] Le code est formaté (`flutter format .`)
- [ ] Pas de warnings (`flutter analyze`)
- [ ] Documentation mise à jour si nécessaire
- [ ] Screenshots ajoutés pour les changements UI
- [ ] Testé sur Android et iOS (si possible)

## 🎨 Guidelines UI/UX

### Design System

Utilisez les composants existants :
```dart
// ✅ Utilisez les widgets personnalisés
GradientButton(
  text: 'Confirmer',
  onPressed: () {},
)

// ❌ N'utilisez pas de widgets génériques
ElevatedButton(
  onPressed: () {},
  child: Text('Confirmer'),
)
```

### Couleurs

```dart
// ✅ Utilisez la palette définie
Container(
  color: AppColors.primary,
)

// ❌ N'utilisez pas de couleurs hardcodées
Container(
  color: Color(0xFF6B4CE6),
)
```

### Typographie

```dart
// ✅ Utilisez le thème
Text(
  'Titre',
  style: Theme.of(context).textTheme.headlineMedium,
)

// ❌ N'utilisez pas de styles inline
Text(
  'Titre',
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
)
```

## 🐛 Signaler un Bug

### Template d'Issue

```markdown
**Description du bug**
Description claire et concise du bug.

**Pour reproduire**
1. Aller sur '...'
2. Cliquer sur '...'
3. Scroller jusqu'à '...'
4. Voir l'erreur

**Comportement attendu**
Description du comportement attendu.

**Screenshots**
Si applicable, ajoutez des screenshots.

**Environnement**
- Device: [ex: iPhone 12]
- OS: [ex: iOS 15.0]
- Version de l'app: [ex: 1.0.0]

**Logs**
```
Collez les logs ici
```

**Contexte additionnel**
Tout autre contexte utile.
```

## ✨ Proposer une Fonctionnalité

### Template d'Issue

```markdown
**La fonctionnalité résout-elle un problème ?**
Description claire du problème. Ex: Je suis toujours frustré quand [...]

**Solution proposée**
Description claire de ce que vous voulez.

**Alternatives considérées**
Description des solutions alternatives.

**Contexte additionnel**
Tout autre contexte ou screenshots.
```

## 📚 Documentation

### Documenter le Code

```dart
/// Widget qui affiche le profil utilisateur.
///
/// Ce widget prend en paramètre les informations de l'utilisateur
/// et les affiche dans un format standardisé.
///
/// Exemple d'utilisation:
/// ```dart
/// UserProfile(
///   name: 'Jean Dupont',
///   email: 'jean@example.com',
/// )
/// ```
class UserProfile extends StatelessWidget {
  /// Le nom complet de l'utilisateur
  final String name;
  
  /// L'adresse email de l'utilisateur
  final String email;
  
  const UserProfile({
    super.key,
    required this.name,
    required this.email,
  });
  
  @override
  Widget build(BuildContext context) {
    // ...
  }
}
```

## 🔍 Review Process

### Ce que nous regardons

1. **Qualité du code** : Lisibilité, maintenabilité
2. **Tests** : Coverage et pertinence
3. **Performance** : Pas de régressions
4. **Design** : Cohérence avec l'existant
5. **Documentation** : Clarté et complétude

### Délais

- **Première review** : Sous 48h
- **Reviews suivantes** : Sous 24h
- **Merge** : Dès que 2 reviewers approuvent

## 🏆 Reconnaissance

Les contributeurs sont listés dans :
- README.md
- Page "À propos" de l'app
- Release notes

## 📞 Besoin d'Aide ?

- **Discord** : [Lien vers Discord]
- **Email** : dev@bougaho.com
- **GitHub Discussions** : Pour les questions générales

## 📜 Code de Conduite

### Notre Engagement

Nous nous engageons à faire de la participation à notre projet une expérience sans harcèlement pour tous.

### Standards

**Comportements encouragés** :
- Utiliser un langage accueillant et inclusif
- Respecter les points de vue différents
- Accepter les critiques constructives
- Se concentrer sur ce qui est mieux pour la communauté

**Comportements inacceptables** :
- Langage ou images sexualisés
- Trolling, commentaires insultants
- Harcèlement public ou privé
- Publication d'informations privées

### Application

Les mainteneurs peuvent supprimer, éditer ou rejeter les contributions qui ne respectent pas ce code de conduite.

## 🎉 Merci !

Merci de contribuer à Bougaho ! Chaque contribution, petite ou grande, est appréciée.

---

**Happy Coding ! 🚀**
