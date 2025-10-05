import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../providers/onboarding_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  
  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Bienvenue sur Bougaho',
      description: 'Votre assistant automobile tout-en-un pour tous vos besoins',
      icon: Icons.directions_car_rounded,
      color: AppColors.primary,
    ),
    OnboardingPage(
      title: 'Diagnostic Intelligent',
      description: 'Identifiez rapidement les problèmes de votre véhicule',
      icon: Icons.analytics_rounded,
      color: AppColors.secondary,
    ),
    OnboardingPage(
      title: 'Services à Domicile',
      description: 'Mécanique, dépannage et lavage où que vous soyez',
      icon: Icons.build_rounded,
      color: AppColors.accent,
    ),
    OnboardingPage(
      title: 'Marketplace',
      description: 'Achetez et vendez véhicules et pièces détachées',
      icon: Icons.shopping_bag_rounded,
      color: AppColors.primary,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<OnboardingProvider>(
          builder: (context, provider, _) {
            return Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      provider.setCurrentPage(index);
                    },
                    itemCount: _pages.length,
                    itemBuilder: (context, index) {
                      return _buildPage(_pages[index]);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _pages.length,
                          (index) => _buildDot(index, provider.currentPage),
                        ),
                      ),
                      const SizedBox(height: 32),
                      GradientButton(
                        text: provider.currentPage == _pages.length - 1
                            ? 'Commencer'
                            : 'Suivant',
                        onPressed: () {
                          if (provider.currentPage == _pages.length - 1) {
                            context.go('/initial-choice');
                          } else {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        color: _pages[provider.currentPage].color,
                      ),
                      if (provider.currentPage < _pages.length - 1) ...[
                        const SizedBox(height: 16),
                        TextButton(
                          onPressed: () {
                            context.go('/user-type-selection');
                          },
                          child: const Text(
                            'Passer',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 180,
              height: 180,
            decoration: BoxDecoration(
              color: page.color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: page.color.withOpacity(0.3),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Icon(
              page.icon,
              size: 100,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 60),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            page.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index, int currentPage) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: currentPage == index ? 32 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: currentPage == index ? _pages[index].color : AppColors.border,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

