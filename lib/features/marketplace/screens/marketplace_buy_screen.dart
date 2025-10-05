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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildFilterBar(),
          Expanded(
            child: _buildVehiclesList(),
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
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Acheter un véhicule',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Trouvez votre prochaine voiture',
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

  Widget _buildVehiclesList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      itemCount: _vehicles.length,
      itemBuilder: (context, index) {
        return _buildVehicleCard(_vehicles[index]);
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
}
