import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'vehicle_detail_screen.dart';

class MarketplaceBuyScreen extends StatefulWidget {
  final String category; // 'vehicles' or 'parts'
  
  const MarketplaceBuyScreen({
    super.key,
    this.category = 'vehicles',
  });

  @override
  State<MarketplaceBuyScreen> createState() => _MarketplaceBuyScreenState();
}

class _MarketplaceBuyScreenState extends State<MarketplaceBuyScreen> {
  
  String _getCategoryTitle() {
    switch (widget.category) {
      case 'vehicles':
        return 'Véhicules à vendre';
      case 'accessories':
        return 'Accessoires disponibles';
      case 'parts':
        return 'Pièces détachées';
      default:
        return 'Marketplace';
    }
  }
  
  List<Map<String, dynamic>> _getItems() {
    switch (widget.category) {
      case 'vehicles':
        return _vehicles;
      case 'accessories':
        return _accessories;
      case 'parts':
        return _parts;
      default:
        return [];
    }
  }
  
  final List<Map<String, dynamic>> _vehicles = [
    {
      'id': '1',
      'brand': 'Renault',
      'model': 'Clio V',
      'year': 2021,
      'price': 8500000,
      'mileage': 35000,
      'fuel': 'Essence',
      'transmission': 'Manuelle',
      'location': 'Abidjan, Cocody',
      'seller': 'Jean Kouassi',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Excellent état, première main, entretien complet',
    },
    {
      'id': '2',
      'brand': 'Peugeot',
      'model': '208',
      'year': 2020,
      'price': 7200000,
      'mileage': 42000,
      'fuel': 'Diesel',
      'transmission': 'Automatique',
      'location': 'Abidjan, Yopougon',
      'seller': 'Marie Koné',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Très bon état, toutes options',
    },
    {
      'id': '3',
      'brand': 'Volkswagen',
      'model': 'Golf 8',
      'year': 2022,
      'price': 13500000,
      'mileage': 18000,
      'fuel': 'Hybride',
      'transmission': 'Automatique',
      'location': 'Abidjan, Marcory',
      'seller': 'Pierre Diabaté',
      'images': ['placeholder'],
      'isFavorite': true,
      'description': 'Comme neuve, garantie constructeur',
    },
    {
      'id': '4',
      'brand': 'Citroën',
      'model': 'C3',
      'year': 2019,
      'price': 6000000,
      'mileage': 55000,
      'fuel': 'Essence',
      'transmission': 'Manuelle',
      'location': 'Abidjan, Koumassi',
      'seller': 'Sophie Traoré',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Bon état général, entretien régulier',
    },
  ];
  
  final List<Map<String, dynamic>> _accessories = [
    {
      'id': 'acc1',
      'name': 'Dashcam HD 1080p',
      'category': 'Électronique',
      'price': 45000,
      'condition': 'Neuf',
      'location': 'Abidjan, Plateau',
      'seller': 'Tech Auto CI',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Caméra embarquée HD avec vision nocturne',
    },
    {
      'id': 'acc2',
      'name': 'Tapis de sol universel',
      'category': 'Intérieur',
      'price': 15000,
      'condition': 'Neuf',
      'location': 'Abidjan, Adjamé',
      'seller': 'Auto Confort',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Set de 4 tapis en caoutchouc',
    },
    {
      'id': 'acc3',
      'name': 'Support téléphone magnétique',
      'category': 'Électronique',
      'price': 8000,
      'condition': 'Neuf',
      'location': 'Abidjan, Cocody',
      'seller': 'Mobile Auto',
      'images': ['placeholder'],
      'isFavorite': true,
      'description': 'Support aimanté pour tableau de bord',
    },
    {
      'id': 'acc4',
      'name': 'Housse de siège cuir',
      'category': 'Intérieur',
      'price': 35000,
      'condition': 'Neuf',
      'location': 'Abidjan, Yopougon',
      'seller': 'Sellerie Auto Plus',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Housse complète en simili-cuir noir',
    },
  ];
  
  final List<Map<String, dynamic>> _parts = [
    {
      'id': 'part1',
      'name': 'Batterie 12V 70Ah',
      'category': 'Électrique',
      'price': 65000,
      'condition': 'Neuf',
      'compatibility': 'Peugeot, Renault, Citroën',
      'location': 'Abidjan, Adjamé',
      'seller': 'Pièces Auto CI',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Batterie garantie 2 ans',
    },
    {
      'id': 'part2',
      'name': 'Plaquettes de frein avant',
      'category': 'Freinage',
      'price': 25000,
      'condition': 'Neuf',
      'compatibility': 'Renault Clio, Megane',
      'location': 'Abidjan, Marcory',
      'seller': 'Garage Kouassi',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Plaquettes céramique haute performance',
    },
    {
      'id': 'part3',
      'name': 'Filtre à huile',
      'category': 'Moteur',
      'price': 5000,
      'condition': 'Neuf',
      'compatibility': 'Universel diesel',
      'location': 'Abidjan, Koumassi',
      'seller': 'Pièces Express',
      'images': ['placeholder'],
      'isFavorite': true,
      'description': 'Filtre haute qualité',
    },
    {
      'id': 'part4',
      'name': 'Phares LED avant',
      'category': 'Éclairage',
      'price': 85000,
      'condition': 'Occasion',
      'compatibility': 'Volkswagen Golf 7',
      'location': 'Abidjan, Cocody',
      'seller': 'Auto Lumière',
      'images': ['placeholder'],
      'isFavorite': false,
      'description': 'Phares d\'origine en excellent état',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildFilterBar(),
          Expanded(
            child: _buildItemsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.marketplaceColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.marketplaceColor.withOpacity(0.3),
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
            children: [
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
                          _getCategoryTitle(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.category == 'vehicles' 
                              ? 'Trouvez votre prochaine voiture'
                              : widget.category == 'accessories'
                                  ? 'Équipez votre véhicule'
                                  : 'Trouvez vos pièces',
                          style: const TextStyle(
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
                    child: const Icon(
                      Icons.search,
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

  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${_vehicles.length} véhicules disponibles',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              // TODO: Implement filtering logic
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Filtre: $value - En développement')),
              );
            },
            child: Container(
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
                    Icons.filter_list,
                    size: 18,
                    color: AppColors.marketplaceColor,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Filtrer',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.marketplaceColor,
                    ),
                  ),
                ],
              ),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'all', child: Text('Tous')),
              const PopupMenuItem(value: 'recent', child: Text('Plus récents')),
              const PopupMenuItem(value: 'price_low', child: Text('Prix croissant')),
              const PopupMenuItem(value: 'price_high', child: Text('Prix décroissant')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemsList() {
    final items = _getItems();
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        if (widget.category == 'vehicles') {
          return _buildVehicleCard(item);
        } else if (widget.category == 'accessories') {
          return _buildAccessoryCard(item);
        } else {
          return _buildPartCard(item);
        }
      },
    );
  }

  Widget _buildVehicleCard(Map<String, dynamic> vehicle) {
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
                builder: (context) => VehicleDetailScreen(vehicle: vehicle),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              Stack(
                children: [
                  Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: AppColors.marketplaceColor.withOpacity(0.1),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.directions_car,
                        size: 80,
                        color: AppColors.marketplaceColor.withOpacity(0.3),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        vehicle['isFavorite']
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: vehicle['isFavorite']
                            ? Colors.red
                            : AppColors.textSecondary,
                        size: 20,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.marketplaceColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${vehicle['year']}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              // Informations
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${vehicle['brand']} ${vehicle['model']}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.speed,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${vehicle['mileage']} km',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.local_gas_station,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          vehicle['fuel'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.settings,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          vehicle['transmission'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: AppColors.marketplaceColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          vehicle['location'],
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.marketplaceColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${vehicle['price'].toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]} ')} FCFA',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.marketplaceColor,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.marketplaceColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Contacter'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccessoryCard(Map<String, dynamic> accessory) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            // Navigation vers détail accessoire
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.shopping_bag_rounded,
                    size: 40,
                    color: AppColors.secondary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        accessory['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        accessory['category'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              accessory['condition'],
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.success,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${accessory['price']} FCFA',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.marketplaceColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPartCard(Map<String, dynamic> part) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            // Navigation vers détail pièce
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.settings_rounded,
                    size: 40,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        part['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        part['category'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Compatible: ${part['compatibility']}',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary.withOpacity(0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: part['condition'] == 'Neuf' 
                                  ? AppColors.success.withOpacity(0.1)
                                  : AppColors.warning.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              part['condition'],
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: part['condition'] == 'Neuf' 
                                    ? AppColors.success
                                    : AppColors.warning,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${part['price']} FCFA',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.marketplaceColor,
                            ),
                          ),
                        ],
                      ),
                    ],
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
