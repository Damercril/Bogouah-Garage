# Guide d'Installation - Bougaho

Ce guide vous accompagne pas à pas pour installer et lancer l'application Bougaho.

## 📋 Prérequis

### 1. Installer Flutter

#### Windows
1. Téléchargez Flutter SDK depuis [flutter.dev](https://flutter.dev/docs/get-started/install/windows)
2. Extrayez le fichier ZIP dans `C:\src\flutter`
3. Ajoutez Flutter au PATH :
   - Recherchez "Variables d'environnement"
   - Ajoutez `C:\src\flutter\bin` au PATH
4. Vérifiez l'installation :
```bash
flutter doctor
```

#### macOS
```bash
# Installer avec Homebrew
brew install flutter

# Vérifier l'installation
flutter doctor
```

#### Linux
```bash
# Télécharger Flutter
cd ~/development
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.x.x-stable.tar.xz
tar xf flutter_linux_3.x.x-stable.tar.xz

# Ajouter au PATH
export PATH="$PATH:`pwd`/flutter/bin"

# Vérifier
flutter doctor
```

### 2. Installer les Outils de Développement

#### Android Studio
1. Téléchargez depuis [developer.android.com](https://developer.android.com/studio)
2. Installez Android SDK
3. Installez les plugins Flutter et Dart
4. Configurez un émulateur Android

#### VS Code (Optionnel)
1. Téléchargez depuis [code.visualstudio.com](https://code.visualstudio.com/)
2. Installez les extensions :
   - Flutter
   - Dart
   - Flutter Widget Snippets

### 3. Vérifier l'Installation

```bash
flutter doctor -v
```

Assurez-vous que tous les éléments sont cochés ✓

## 🚀 Installation du Projet

### 1. Cloner le Repository

```bash
git clone https://github.com/votre-repo/bougaho.git
cd Bougaho
```

### 2. Installer les Dépendances

```bash
flutter pub get
```

### 3. Générer les Fichiers

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📱 Lancer l'Application

### Sur Émulateur Android

1. Démarrez un émulateur depuis Android Studio
2. Vérifiez les appareils disponibles :
```bash
flutter devices
```
3. Lancez l'application :
```bash
flutter run
```

### Sur Appareil Physique Android

1. Activez le mode développeur sur votre téléphone :
   - Paramètres → À propos du téléphone
   - Tapez 7 fois sur "Numéro de build"
2. Activez le débogage USB
3. Connectez votre téléphone
4. Lancez :
```bash
flutter run
```

### Sur iOS (macOS uniquement)

1. Installez Xcode depuis l'App Store
2. Installez CocoaPods :
```bash
sudo gem install cocoapods
```
3. Installez les dépendances iOS :
```bash
cd ios
pod install
cd ..
```
4. Lancez :
```bash
flutter run
```

## 🔧 Configuration Avancée

### Firebase (Optionnel)

#### Android
1. Créez un projet sur [Firebase Console](https://console.firebase.google.com/)
2. Ajoutez une application Android
3. Téléchargez `google-services.json`
4. Placez-le dans `android/app/`
5. Ajoutez dans `android/build.gradle` :
```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.3.15'
}
```
6. Ajoutez dans `android/app/build.gradle` :
```gradle
apply plugin: 'com.google.gms.google-services'
```

#### iOS
1. Téléchargez `GoogleService-Info.plist`
2. Placez-le dans `ios/Runner/`
3. Ouvrez `ios/Runner.xcworkspace` dans Xcode
4. Ajoutez le fichier au projet

### Google Maps (Optionnel)

#### Android
1. Obtenez une clé API sur [Google Cloud Console](https://console.cloud.google.com/)
2. Ajoutez dans `android/app/src/main/AndroidManifest.xml` :
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="VOTRE_CLE_API"/>
```

#### iOS
1. Ajoutez dans `ios/Runner/AppDelegate.swift` :
```swift
GMSServices.provideAPIKey("VOTRE_CLE_API")
```

## 🐛 Résolution des Problèmes

### Erreur : "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### Erreur : "CocoaPods not installed"
```bash
sudo gem install cocoapods
pod setup
```

### Erreur : "Unable to locate Android SDK"
1. Ouvrez Android Studio
2. File → Settings → Appearance & Behavior → System Settings → Android SDK
3. Notez le chemin du SDK
4. Ajoutez au PATH ou configurez dans Flutter :
```bash
flutter config --android-sdk /chemin/vers/android-sdk
```

### Erreur : "Waiting for another flutter command to release the startup lock"
```bash
rm -rf /path/to/flutter/bin/cache/lockfile
```

## 📦 Build de Production

### Android APK
```bash
flutter build apk --release
```
Le fichier sera dans `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (Pour Play Store)
```bash
flutter build appbundle --release
```
Le fichier sera dans `build/app/outputs/bundle/release/app-release.aab`

### iOS (macOS uniquement)
```bash
flutter build ios --release
```
Ouvrez ensuite Xcode pour archiver et soumettre à l'App Store

## 🧪 Tests

### Lancer les Tests
```bash
flutter test
```

### Tests d'Intégration
```bash
flutter drive --target=test_driver/app.dart
```

## 📊 Analyse du Code

### Vérifier la Qualité du Code
```bash
flutter analyze
```

### Formater le Code
```bash
flutter format .
```

## 🔄 Mise à Jour

### Mettre à Jour Flutter
```bash
flutter upgrade
```

### Mettre à Jour les Dépendances
```bash
flutter pub upgrade
```

## 📚 Ressources Utiles

- [Documentation Flutter](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter Cookbook](https://flutter.dev/docs/cookbook)
- [Provider Documentation](https://pub.dev/packages/provider)
- [GoRouter Documentation](https://pub.dev/packages/go_router)

## 💡 Conseils

1. **Hot Reload** : Appuyez sur `r` dans le terminal pour recharger rapidement
2. **Hot Restart** : Appuyez sur `R` pour redémarrer complètement
3. **DevTools** : Utilisez `flutter pub global activate devtools` puis `flutter pub global run devtools`
4. **Logs** : Utilisez `flutter logs` pour voir les logs en temps réel

## 🆘 Support

Si vous rencontrez des problèmes :
1. Consultez la [FAQ](https://flutter.dev/docs/resources/faq)
2. Recherchez sur [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
3. Ouvrez une issue sur GitHub
4. Contactez support@bougaho.com

---

**Bon développement ! 🚀**
