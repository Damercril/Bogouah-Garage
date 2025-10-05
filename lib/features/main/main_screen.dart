import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../home/screens/home_screen.dart';
import '../services/screens/services_menu_screen.dart';
import '../proximity/screens/proximity_screen.dart';
import '../marketplace/screens/marketplace_choice_screen.dart';
import '../account/screens/account_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  final List<Widget> _screens = const [
    HomeScreen(),
    ServicesMenuScreen(),
    ProximityScreen(), // Écran d'urgence
    MarketplaceChoiceScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
              spreadRadius: 5,
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItemNew(
                icon: Icons.home_rounded,
                label: 'Accueil',
                index: 0,
              ),
              _buildNavItemNew(
                icon: Icons.build_rounded,
                label: 'Services',
                index: 1,
              ),
              _buildNavItemNew(
                icon: Icons.emergency_rounded,
                label: 'Urgence',
                index: 2,
              ),
              _buildNavItemNew(
                icon: Icons.shopping_bag_rounded,
                label: 'Market',
                index: 3,
              ),
              _buildNavItemNew(
                icon: Icons.person_rounded,
                label: 'Profil',
                index: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItemNew({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _currentIndex == index;
    final isEmergency = index == 2; // Index de l'urgence
    
    // Couleur spéciale pour l'urgence
    final Color itemColor = isEmergency 
      ? AppColors.breakdownColor 
      : (isSelected ? AppColors.primary : AppColors.textSecondary);
    
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: isEmergency
                  ? (isSelected ? AppColors.breakdownColor.withOpacity(0.15) : AppColors.breakdownColor.withOpacity(0.1))
                  : (isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 20,
                color: itemColor,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: itemColor,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}

