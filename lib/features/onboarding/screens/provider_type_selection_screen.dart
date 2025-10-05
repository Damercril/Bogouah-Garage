import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/onboarding_provider.dart';
import 'provider_onboarding_screen.dart';

class ProviderTypeSelectionScreen extends StatelessWidget {
  const ProviderTypeSelectionScreen({super.key});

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
                // Back button
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                    iconSize: 20,
                    padding: EdgeInsets.zero,
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Type de prestataire',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Quel type de service proposez-vous ?',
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
                        childAspectRatio: 0.9,
                        children: [
                          _ProviderTypeCard(
                            title: 'Garage',
                            subtitle: 'Réparation complète',
                            icon: Icons.garage_rounded,
                            color: AppColors.mechanicColor,
                            isSelected: provider.selectedUserType == UserType.mechanic,
                            onTap: () {
                              provider.selectUserType(UserType.mechanic);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const ProviderOnboardingScreen(
                                    providerType: 'garage',
                                  ),
                                ),
                              );
                            },
                          ),
                          _ProviderTypeCard(
                            title: 'Mécanicien',
                            subtitle: 'Réparation et entretien',
                            icon: Icons.build_rounded,
                            color: AppColors.secondary,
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
                          _ProviderTypeCard(
                            title: 'Laverie',
                            subtitle: 'Lavage automobile',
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
                          _ProviderTypeCard(
                            title: 'Dépanneur',
                            subtitle: 'Dépannage d\'urgence',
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProviderTypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ProviderTypeCard({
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
        child: Padding(
          padding: const EdgeInsets.all(12),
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
                  size: 28,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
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
