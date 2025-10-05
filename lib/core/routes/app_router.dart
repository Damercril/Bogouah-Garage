import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/onboarding/screens/initial_choice_screen.dart';
import '../../features/onboarding/screens/user_type_selection_screen.dart';
import '../../features/onboarding/screens/provider_type_selection_screen.dart';
import '../../features/onboarding/screens/profile_setup_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/main/main_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/diagnostic/screens/diagnostic_screen.dart';
import '../../features/diagnostic/screens/diagnostic_result_screen.dart';
import '../../features/services/screens/services_screen.dart';
import '../../features/services/screens/mechanic_detail_screen.dart';
import '../../features/breakdown/screens/emergency_breakdown_screen.dart';
import '../../features/services/screens/wash_screen.dart';
import '../../features/marketplace/screens/marketplace_screen.dart';
import '../../features/marketplace/screens/product_detail_screen.dart';
import '../../features/marketplace/screens/create_listing_screen.dart';
import '../../features/account/screens/account_screen.dart';
import '../../features/account/screens/settings_screen.dart';
import '../../features/account/screens/history_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      // Onboarding & Auth
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/initial-choice',
        builder: (context, state) => const InitialChoiceScreen(),
      ),
      GoRoute(
        path: '/user-type-selection',
        builder: (context, state) => const UserTypeSelectionScreen(),
      ),
      GoRoute(
        path: '/provider-type-selection',
        builder: (context, state) => const ProviderTypeSelectionScreen(),
      ),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) {
          final userType = state.extra as String;
          return ProfileSetupScreen(userType: userType);
        },
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main App
      GoRoute(
        path: '/main',
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      
      // Diagnostic
      GoRoute(
        path: '/diagnostic',
        builder: (context, state) => const DiagnosticScreen(),
      ),
      GoRoute(
        path: '/diagnostic-result',
        builder: (context, state) {
          final result = state.extra as Map<String, dynamic>;
          return DiagnosticResultScreen(result: result);
        },
      ),
      
      // Services
      GoRoute(
        path: '/services',
        builder: (context, state) => const ServicesScreen(),
      ),
      GoRoute(
        path: '/mechanic-detail',
        builder: (context, state) {
          final mechanicId = state.extra as String;
          return MechanicDetailScreen(mechanicId: mechanicId);
        },
      ),
      GoRoute(
        path: '/breakdown',
        builder: (context, state) => const EmergencyBreakdownScreen(),
      ),
      GoRoute(
        path: '/wash',
        builder: (context, state) => const WashScreen(),
      ),
      
      // Marketplace
      GoRoute(
        path: '/marketplace',
        builder: (context, state) => const MarketplaceScreen(),
      ),
      GoRoute(
        path: '/product-detail',
        builder: (context, state) {
          final productId = state.extra as String;
          return ProductDetailScreen(productId: productId);
        },
      ),
      GoRoute(
        path: '/create-listing',
        builder: (context, state) => const CreateListingScreen(),
      ),
      
      // Account
      GoRoute(
        path: '/account',
        builder: (context, state) => const AccountScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/history',
        builder: (context, state) => const HistoryScreen(),
      ),
    ],
  );
}

