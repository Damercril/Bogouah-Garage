import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'provider_detail_screen.dart';

class ServiceProvidersScreen extends StatefulWidget {
  final String serviceType;
  final String serviceTitle;
  final Color serviceColor;
  final IconData serviceIcon;

  const ServiceProvidersScreen({
    super.key,
    required this.serviceType,
    required this.serviceTitle,
    required this.serviceColor,
    required this.serviceIcon,
  });

  @override
  State<ServiceProvidersScreen> createState() => _ServiceProvidersScreenState();
}

class _ServiceProvidersScreenState extends State<ServiceProvidersScreen>
    with TickerProviderStateMixin {
  bool _isSearching = true;
  String _sortBy = 'distance'; // distance, rating, price
  late AnimationController _sonarController;

  @override
  void initState() {
    super.initState();
    _sonarController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();
    _loadProviders();
  }

  @override
  void dispose() {
    _sonarController.dispose();
    super.dispose();
  }

  Future<void> _loadProviders() async {
    // Simuler la recherche avec sonar pendant 3 secondes
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      setState(() {
        _isSearching = false;
      });
    }
  }

  // Données simulées - à remplacer par des vraies données de votre backend
  List<Map<String, dynamic>> _getProviders() {
    return [
      {
        'name': 'Garage Kouassi & Fils',
        'rating': 4.8,
        'reviewCount': 156,
        'distance': 0.8,
        'address': 'Boulevard Latrille',
        'city': 'Abidjan, Cocody',
        'phone': '+225 07 12 34 56 78',
        'isOpen': true,
        'specialties': ['Révision', 'Diagnostic', 'Réparation'],
        'price': 'Moyen',
      },
      {
        'name': 'Auto Service Yopougon',
        'rating': 4.5,
        'reviewCount': 98,
        'distance': 1.2,
        'address': 'Rue Princesse',
        'city': 'Abidjan, Yopougon',
        'phone': '+225 05 23 45 67 89',
        'isOpen': true,
        'specialties': ['Carrosserie', 'Peinture'],
        'price': 'Élevé',
      },
      {
        'name': 'Mécanique Traoré',
        'rating': 4.3,
        'reviewCount': 67,
        'distance': 2.5,
        'address': 'Avenue 7',
        'city': 'Abidjan, Marcory',
        'phone': '+225 01 34 56 78 90',
        'isOpen': false,
        'specialties': ['Entretien rapide', 'Vidange'],
        'price': 'Bas',
      },
      {
        'name': 'Garage Pro Koumassi',
        'rating': 4.9,
        'reviewCount': 234,
        'distance': 3.1,
        'address': 'Boulevard du Gabon',
        'city': 'Abidjan, Koumassi',
        'phone': '+225 07 45 67 89 01',
        'isOpen': true,
        'specialties': ['Électricité', 'Climatisation', 'Diagnostic'],
        'price': 'Moyen',
      },
      {
        'name': 'Atelier Diabaté',
        'rating': 4.1,
        'reviewCount': 45,
        'distance': 4.7,
        'address': 'Rue du Commerce',
        'city': 'Abidjan, Adjamé',
        'phone': '+225 05 56 78 90 12',
        'isOpen': true,
        'specialties': ['Pneumatique', 'Freinage'],
        'price': 'Bas',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          _buildHeader(context),
          
          // Filtres et tri
          _buildFiltersBar(),
          
          // Animation sonar ou liste des prestataires
          Expanded(
            child: _isSearching
                ? _buildSonarSearch()
                : _buildProvidersList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: widget.serviceColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: widget.serviceColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bouton retour et titre
              Row(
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
                          widget.serviceTitle,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Prestataires à proximité',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      widget.serviceIcon,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSonarSearch() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animation sonar
          SizedBox(
            width: 250,
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Cercles d'onde
                ...List.generate(3, (index) {
                  return AnimatedBuilder(
                    animation: _sonarController,
                    builder: (context, child) {
                      final delay = index * 0.33;
                      final value = (_sonarController.value + delay) % 1.0;
                      return Container(
                        width: 250 * value,
                        height: 250 * value,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: widget.serviceColor.withOpacity(1 - value),
                            width: 2,
                          ),
                        ),
                      );
                    },
                  );
                }),
                // Point central
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: widget.serviceColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: widget.serviceColor.withOpacity(0.5),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.search,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'Recherche en cours...',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Recherche de prestataires\n${widget.serviceTitle}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFiltersBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          // Nombre de résultats
          Expanded(
            child: Text(
              '${_getProviders().length} prestataires trouvés',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          // Bouton tri
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.sort_rounded,
                  size: 18,
                  color: widget.serviceColor,
                ),
                const SizedBox(width: 6),
                Text(
                  _sortBy == 'distance' ? 'Distance' : _sortBy == 'rating' ? 'Note' : 'Prix',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: widget.serviceColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProvidersList() {
    final providers = _getProviders();
    
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      itemCount: providers.length,
      itemBuilder: (context, index) {
        final provider = providers[index];
        return _buildProviderCard(provider);
      },
    );
  }

  Widget _buildProviderCard(Map<String, dynamic> provider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProviderDetailScreen(
                  provider: provider,
                  serviceColor: widget.serviceColor,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête avec nom et distance
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            provider['name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 14,
                                color: widget.serviceColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${provider['distance']} km',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: widget.serviceColor,
                                ),
                              ),
                              const SizedBox(width: 12),
                              if (provider['isOpen'])
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.success.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'Ouvert',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.success,
                                    ),
                                  ),
                                )
                              else
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.error.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'Fermé',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.error,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Note
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: widget.serviceColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: widget.serviceColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            provider['rating'].toString(),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: widget.serviceColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),
                
                // Adresse
                Row(
                  children: [
                    const Icon(
                      Icons.place_outlined,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${provider['address']}, ${provider['city']}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                // Spécialités
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: (provider['specialties'] as List<String>).map((specialty) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        specialty,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                
                const SizedBox(height: 12),
                
                // Actions
                Row(
                  children: [
                    // Avis
                    Expanded(
                      child: Text(
                        '${provider['reviewCount']} avis',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    // Prix
                    Text(
                      provider['price'],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: widget.serviceColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Bouton appel
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: widget.serviceColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.phone,
                          size: 18,
                          color: widget.serviceColor,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          // TODO: Appeler le prestataire
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Bouton itinéraire
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: widget.serviceColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.directions,
                          size: 18,
                          color: Colors.white,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          // TODO: Ouvrir l'itinéraire
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
