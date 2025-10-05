# Mise à jour du flux d'onboarding

## Nouveau flux en 2 étapes

### Ancien flux (4 options directes)
```
Onboarding → Sélection utilisateur (4 cartes)
              ├─ Client
              ├─ Mécanicien
              ├─ Laverie
              └─ Dépanneur
```

### Nouveau flux (2 étapes)
```
Onboarding → Choix initial (2 cartes)
              ├─ Client → Client Onboarding
              │            ├─ Enregistrer véhicule
              │            └─ Plus tard
              │
              └─ Prestataire → Sélection type prestataire (3 cartes)
                                ├─ Mécanicien/Garage
                                ├─ Laverie
                                └─ Dépanneur
                                     ↓
                              Formulaire entreprise
```

## Fichiers créés

1. **`initial_choice_screen.dart`**
   - Écran de choix entre Client et Prestataire
   - 2 grandes cartes avec gradient
   - Design moderne et épuré

2. **`provider_type_selection_screen.dart`**
   - Écran de sélection du type de prestataire
   - 3 cartes (Mécanicien, Laverie, Dépanneur)
   - Bouton retour pour revenir au choix initial
   - Grid layout 2 colonnes

## Fichiers modifiés

1. **`app_router.dart`**
   - Ajout de la route `/initial-choice`
   - Ajout de la route `/provider-type-selection`

2. **`onboarding_screen.dart`**
   - Navigation vers `/initial-choice` au lieu de `/user-type-selection`

## Navigation détaillée

### Étape 1 : Choix initial
**Écran** : `InitialChoiceScreen`
- **Client** → `ClientOnboardingScreen`
- **Prestataire** → `ProviderTypeSelectionScreen`

### Étape 2a : Si Client
**Écran** : `ClientOnboardingScreen`
- **Oui, enregistrer mon véhicule** → `AddVehicleScreen(isFromOnboarding: true)` → `MainScreen`
- **Non, plus tard** → `MainScreen`

### Étape 2b : Si Prestataire
**Écran** : `ProviderTypeSelectionScreen`
- **Mécanicien/Garage** → `ProviderOnboardingScreen(providerType: 'mechanic')`
- **Laverie** → `ProviderOnboardingScreen(providerType: 'washService')`
- **Dépanneur** → `ProviderOnboardingScreen(providerType: 'breakdownService')`

### Étape 3 : Formulaire prestataire
**Écran** : `ProviderOnboardingScreen`
- Remplir le formulaire → `MainScreen`
- Passer cette étape → `MainScreen`

## Design des écrans

### InitialChoiceScreen
- 2 grandes cartes horizontales
- Icônes circulaires (70x70)
- Gradient de couleur
- Flèche de navigation à droite
- Bouton "J'ai déjà un compte" en bas

### ProviderTypeSelectionScreen
- Bouton retour en haut à gauche
- Grid 2 colonnes
- 3 cartes colorées (Mécanicien, Laverie, Dépanneur)
- Icônes circulaires (60x60)
- Animation au survol/sélection

## Avantages du nouveau flux

1. **Plus clair** : Séparation nette entre clients et prestataires
2. **Moins de choix initiaux** : 2 au lieu de 4 réduit la charge cognitive
3. **Meilleur parcours** : Les prestataires voient uniquement les options pertinentes
4. **Navigation logique** : Possibilité de revenir en arrière
5. **Évolutif** : Facile d'ajouter de nouveaux types de prestataires

## Routes disponibles

- `/splash` - Écran de démarrage
- `/onboarding` - Présentation de l'app (4 pages)
- `/initial-choice` - **NOUVEAU** Choix Client/Prestataire
- `/provider-type-selection` - **NOUVEAU** Choix type de prestataire
- `/user-type-selection` - Ancien écran (peut être supprimé)
- `/main` - Écran principal de l'app
