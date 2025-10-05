import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'marketplace_buy_screen.dart';
import 'marketplace_sell_screen.dart';

class MarketplaceCategoryScreen extends StatelessWidget {
  final String action; // 'buy' or 'sell'
  
  const MarketplaceCategoryScreen({
    super.key,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    final isBuy = action == 'buy';
    final color = isBuy ? AppColors.primary : AppColors.secondary;
    final title = isBuy ? 'Acheter' : 'Vendre';
    final icon = isBuy ? Icons.shopping_cart_rounded : Icons.sell_rounded;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        iconSize: 20,
                        padding: EdgeInsets.zero,
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Que souhaitez-vous ?',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        icon,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Catégories
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Véhicules
                  _CategoryCard(
                    icon: Icons.directions_car_rounded,
                    title: 'Véhicules',
                    subtitle: 'Voiture • Moto • Camion',
                    description: isBuy 
                        ? 'Parcourir les véhicules à vendre'
                        : 'Vendre un véhicule',
                    color: AppColors.mechanicColor,
                    onTap: () {
                      if (isBuy) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarketplaceBuyScreen(
                              category: 'vehicles',
                            ),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarketplaceSellScreen(
                              category: 'vehicles',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Accessoires
                  _CategoryCard(
                    icon: Icons.shopping_bag_rounded,
                    title: 'Accessoires',
                    subtitle: 'Équipements • Gadgets',
                    description: isBuy 
                        ? 'Parcourir les accessoires disponibles'
                        : 'Vendre des accessoires',
                    color: AppColors.secondary,
                    onTap: () {
                      if (isBuy) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarketplaceBuyScreen(
                              category: 'accessories',
                            ),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarketplaceSellScreen(
                              category: 'accessories',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Pièces détachées
                  _CategoryCard(
                    icon: Icons.settings_rounded,
                    title: 'Pièces détachées',
                    subtitle: 'Moteur • Freins • Électrique',
                    description: isBuy 
                        ? 'Parcourir les pièces disponibles'
                        : 'Vendre des pièces détachées',
                    color: AppColors.accent,
                    onTap: () {
                      if (isBuy) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarketplaceBuyScreen(
                              category: 'parts',
                            ),
                          ),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MarketplaceSellScreen(
                              category: 'parts',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                  
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String description;
  final Color color;
  final VoidCallback onTap;
  
  const _CategoryCard({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color: color,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
