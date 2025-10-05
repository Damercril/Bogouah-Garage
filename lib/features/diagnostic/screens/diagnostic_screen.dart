import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/gradient_card.dart';
import '../providers/diagnostic_provider.dart';

class DiagnosticScreen extends StatelessWidget {
  const DiagnosticScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(32),
                    bottomRight: Radius.circular(32),
                  ),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Diagnostic',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Identifiez les problèmes de votre véhicule',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Diagnostic Form
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Consumer<DiagnosticProvider>(
                  builder: (context, provider, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Informations du véhicule',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Brand
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Marque',
                            hintText: 'Ex: Renault, Peugeot...',
                            prefixIcon: Icon(Icons.directions_car_rounded),
                          ),
                          onChanged: provider.setBrand,
                        ),
                        const SizedBox(height: 16),
                        
                        // Model
                        TextField(
                          decoration: const InputDecoration(
                            labelText: 'Modèle',
                            hintText: 'Ex: Clio, 308...',
                            prefixIcon: Icon(Icons.car_rental_rounded),
                          ),
                          onChanged: provider.setModel,
                        ),
                        const SizedBox(height: 16),
                        
                        // Year and Mileage
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  labelText: 'Année',
                                  hintText: '2020',
                                  prefixIcon: Icon(Icons.calendar_today_rounded),
                                ),
                                keyboardType: TextInputType.number,
                                onChanged: provider.setYear,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  labelText: 'Kilométrage',
                                  hintText: '50000',
                                  prefixIcon: Icon(Icons.speed_rounded),
                                ),
                                keyboardType: TextInputType.number,
                                onChanged: provider.setMileage,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Symptoms
                        const Text(
                          'Symptômes',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _SymptomChip(
                              label: 'Bruit moteur',
                              isSelected: provider.symptoms.contains('Bruit moteur'),
                              onTap: () {
                                if (provider.symptoms.contains('Bruit moteur')) {
                                  provider.removeSymptom('Bruit moteur');
                                } else {
                                  provider.addSymptom('Bruit moteur');
                                }
                              },
                            ),
                            _SymptomChip(
                              label: 'Voyant moteur',
                              isSelected: provider.symptoms.contains('Voyant moteur'),
                              onTap: () {
                                if (provider.symptoms.contains('Voyant moteur')) {
                                  provider.removeSymptom('Voyant moteur');
                                } else {
                                  provider.addSymptom('Voyant moteur');
                                }
                              },
                            ),
                            _SymptomChip(
                              label: 'Fumée échappement',
                              isSelected: provider.symptoms.contains('Fumée échappement'),
                              onTap: () {
                                if (provider.symptoms.contains('Fumée échappement')) {
                                  provider.removeSymptom('Fumée échappement');
                                } else {
                                  provider.addSymptom('Fumée échappement');
                                }
                              },
                            ),
                            _SymptomChip(
                              label: 'Vibrations',
                              isSelected: provider.symptoms.contains('Vibrations'),
                              onTap: () {
                                if (provider.symptoms.contains('Vibrations')) {
                                  provider.removeSymptom('Vibrations');
                                } else {
                                  provider.addSymptom('Vibrations');
                                }
                              },
                            ),
                            _SymptomChip(
                              label: 'Perte de puissance',
                              isSelected: provider.symptoms.contains('Perte de puissance'),
                              onTap: () {
                                if (provider.symptoms.contains('Perte de puissance')) {
                                  provider.removeSymptom('Perte de puissance');
                                } else {
                                  provider.addSymptom('Perte de puissance');
                                }
                              },
                            ),
                            _SymptomChip(
                              label: 'Consommation élevée',
                              isSelected: provider.symptoms.contains('Consommation élevée'),
                              onTap: () {
                                if (provider.symptoms.contains('Consommation élevée')) {
                                  provider.removeSymptom('Consommation élevée');
                                } else {
                                  provider.addSymptom('Consommation élevée');
                                }
                              },
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // Launch Diagnostic Button
                        GradientButton(
                          text: 'Lancer le diagnostic',
                          icon: Icons.analytics_rounded,
                          onPressed: () async {
                            if (provider.brand.isEmpty || provider.model.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Veuillez remplir les informations du véhicule'),
                                  backgroundColor: AppColors.error,
                                ),
                              );
                              return;
                            }
                            
                            if (provider.symptoms.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Veuillez sélectionner au moins un symptôme'),
                                  backgroundColor: AppColors.error,
                                ),
                              );
                              return;
                            }
                            
                            final result = await provider.runDiagnostic();
                            if (context.mounted) {
                              context.go('/diagnostic-result', extra: result);
                            }
                          },
                          isLoading: provider.isLoading,
                        ),
                        
                        const SizedBox(height: 32),
                        
                        // History
                        if (provider.diagnosticHistory.isNotEmpty) ...[
                          const Text(
                            'Historique',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.diagnosticHistory.length,
                            itemBuilder: (context, index) {
                              final diagnostic = provider.diagnosticHistory[index];
                              return _DiagnosticHistoryCard(
                                diagnostic: diagnostic,
                                onTap: () {
                                  context.go('/diagnostic-result', extra: diagnostic);
                                },
                              );
                            },
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}

class _SymptomChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  
  const _SymptomChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.border,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}

class _DiagnosticHistoryCard extends StatelessWidget {
  final Map<String, dynamic> diagnostic;
  final VoidCallback onTap;
  
  const _DiagnosticHistoryCard({
    required this.diagnostic,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedCard(
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.analytics_rounded,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${diagnostic['brand']} ${diagnostic['model']}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${diagnostic['symptoms'].length} symptômes',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            color: AppColors.textSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }
}

