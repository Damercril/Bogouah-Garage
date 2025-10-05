import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_card.dart';
import '../providers/onboarding_provider.dart';
import 'client_onboarding_screen.dart';
import 'provider_onboarding_screen.dart';

class UserTypeSelectionScreen extends StatelessWidget {
  const UserTypeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: AppColors.background,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Qui êtes-vous ?',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Sélectionnez votre profil pour personnaliser votre expérience',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                    height: 1.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 40),
                Expanded(
                  child: Consumer<OnboardingProvider>(
                    builder: (context, provider, _) {
                      return GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        children: [
                          _UserTypeCard(
                            title: 'Client',
                            subtitle: 'Vous avez besoin de prestataires pour vos voitures',
                            icon: Icons.person_rounded,
                            color: AppColors.primary,
                            isSelected: provider.selectedUserType == UserType.client,
                            onTap: () {
                              provider.selectUserType(UserType.client);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ClientOnboardingScreen(),
                                ),
                              );
                            },
                          ),
                          _UserTypeCard(
                            title: 'Mécanicien / Garage',
                            subtitle: 'Je répare les véhicules',
                            icon: Icons.build_rounded,
                            color: AppColors.mechanicColor,
                            isSelected: provider.selectedUserType == UserType.mechanic,
                            onTap: () {
                              provider.selectUserType(UserType.mechanic);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProviderOnboardingScreen(
                                    providerType: 'mechanic',
                                  ),
                                ),
                              );
                            },
                          ),
                          _UserTypeCard(
                            title: 'Laverie',
                            subtitle: 'Je lave les véhicules',
                            icon: Icons.local_car_wash_rounded,
                            color: AppColors.washColor,
                            isSelected: provider.selectedUserType == UserType.washService,
                            onTap: () {
                              provider.selectUserType(UserType.washService);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProviderOnboardingScreen(
                                    providerType: 'washService',
                                  ),
                                ),
                              );
                            },
                          ),
                          _UserTypeCard(
                            title: 'Dépanneur',
                            subtitle: 'Je dépanne les véhicules',
                            icon: Icons.emergency_rounded,
                            color: AppColors.breakdownColor,
                            isSelected: provider.selectedUserType == UserType.breakdownService,
                            onTap: () {
                              provider.selectUserType(UserType.breakdownService);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProviderOnboardingScreen(
                                    providerType: 'breakdownService',
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      'J\'ai déjà un compte',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UserTypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _UserTypeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: isSelected ? 20 : 12,
              offset: Offset(0, isSelected ? 12 : 8),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withOpacity(0.9),
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

