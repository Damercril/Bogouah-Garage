import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/services/storage_service.dart';
import 'download_pro_screen.dart';

class ProviderOnboardingScreen extends StatefulWidget {
  final String providerType; // 'mechanic', 'washService', 'breakdownService'

  const ProviderOnboardingScreen({
    super.key,
    required this.providerType,
  });

  @override
  State<ProviderOnboardingScreen> createState() => _ProviderOnboardingScreenState();
}

class _ProviderOnboardingScreenState extends State<ProviderOnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _cityController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otherServiceController = TextEditingController();
  
  final Set<String> _selectedServices = {};
  bool _hasOtherService = false;
  bool _isOfficiallyRegistered = false;
  bool _hasProfessionalLocation = false;
  String? _idCardFileName;
  final _rccmNumberController = TextEditingController();
  String? _rccmPhotoFileName;
  final List<String> _locationPhotos = [];

  @override
  void dispose() {
    _businessNameController.dispose();
    _cityController.dispose();
    _phoneController.dispose();
    _otherServiceController.dispose();
    _rccmNumberController.dispose();
    super.dispose();
  }

  String _getProviderTitle() {
    switch (widget.providerType) {
      case 'garage':
        return 'Garage';
      case 'mechanic':
        return 'Mécanicien';
      case 'washService':
        return 'Laverie automobile';
      case 'breakdownService':
        return 'Service de dépannage';
      default:
        return 'Prestataire';
    }
  }

  Color _getProviderColor() {
    switch (widget.providerType) {
      case 'garage':
        return AppColors.mechanicColor;
      case 'mechanic':
        return AppColors.secondary;
      case 'washService':
        return AppColors.washColor;
      case 'breakdownService':
        return AppColors.breakdownColor;
      default:
        return AppColors.primary;
    }
  }

  IconData _getProviderIcon() {
    switch (widget.providerType) {
      case 'garage':
        return Icons.garage_rounded;
      case 'mechanic':
        return Icons.build_rounded;
      case 'washService':
        return Icons.local_car_wash_rounded;
      case 'breakdownService':
        return Icons.emergency_rounded;
      default:
        return Icons.business;
    }
  }

  List<String> _getAvailableServices() {
    switch (widget.providerType) {
      case 'garage':
      case 'mechanic':
        return [
          'Vidange moteur',
          'Révision complète',
          'Freinage',
          'Climatisation',
          'Diagnostic électronique',
          'Changement de pneus',
          'Réparation moteur',
          'Carrosserie',
        ];
      case 'washService':
        return [
          'Lavage extérieur',
          'Lavage intérieur',
          'Lavage complet',
          'Polissage',
          'Nettoyage moteur',
          'Cirage',
        ];
      case 'breakdownService':
        return [
          'Batterie à plat',
          'Panne d\'essence',
          'Crevaison',
          'Problème moteur',
          'Surchauffe',
          'Remorquage',
          'Démarrage',
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getProviderColor();
    
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(color),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enregistrez votre entreprise',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ces informations seront visibles par les clients',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Nom de l'entreprise
                    _buildTextField(
                      controller: _businessNameController,
                      label: 'Nom de l\'entreprise',
                      hint: 'Ex: Garage Kouassi & Fils',
                      icon: Icons.business,
                      color: color,
                    ),
                    const SizedBox(height: 16),
                    
                    // Vous êtes situé où ?
                    _buildTextField(
                      controller: _cityController,
                      label: 'Vous êtes situé où ?',
                      hint: 'Ex: Abidjan, Cocody',
                      icon: Icons.location_city,
                      color: color,
                    ),
                    const SizedBox(height: 12),
                    
                    // Bouton de localisation Google Maps
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Localisation GPS - En développement'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: Icon(Icons.my_location, color: color),
                      label: Text(
                        'Utiliser ma position actuelle',
                        style: TextStyle(color: color),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: color),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Téléphone
                    _buildTextField(
                      controller: _phoneController,
                      label: 'Numéro de téléphone',
                      hint: '+225 XX XX XX XX XX',
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                      color: color,
                    ),
                    const SizedBox(height: 24),
                    
                    // Statut légal
                    const Text(
                      'Statut légal',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Entreprise déclarée officiellement
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.verified_rounded, color: color, size: 24),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Entreprise déclarée officiellement',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Votre entreprise est-elle enregistrée ?',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _isOfficiallyRegistered,
                            activeColor: color,
                            onChanged: (value) {
                              setState(() {
                                _isOfficiallyRegistered = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Garage/Local professionnel
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.store_rounded, color: color, size: 24),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Garage/Local professionnel',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Avez-vous un local dédié ?',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _hasProfessionalLocation,
                            activeColor: color,
                            onChanged: (value) {
                              setState(() {
                                _hasProfessionalLocation = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // RCCM (si entreprise déclarée)
                    if (_isOfficiallyRegistered) ...[
                      const Text(
                        'RCCM (Registre du Commerce)',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Informations de votre registre de commerce',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Numéro RCCM
                      TextFormField(
                        controller: _rccmNumberController,
                        decoration: InputDecoration(
                          labelText: 'Numéro RCCM',
                          hintText: 'Ex: CI-ABJ-2024-B-12345',
                          prefixIcon: Icon(Icons.numbers_rounded, color: color),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: AppColors.divider),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: AppColors.divider),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: color, width: 2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Photo du RCCM
                      InkWell(
                        onTap: () {
                          // TODO: Implémenter l'upload de fichier
                          setState(() {
                            _rccmPhotoFileName = 'RCCM_photo.jpg';
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Upload de RCCM - En développement'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _rccmPhotoFileName != null ? color : AppColors.divider,
                              width: _rccmPhotoFileName != null ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: (_rccmPhotoFileName != null ? color : AppColors.textSecondary).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _rccmPhotoFileName != null ? Icons.check_circle_rounded : Icons.camera_alt_rounded,
                                  color: _rccmPhotoFileName != null ? color : AppColors.textSecondary,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _rccmPhotoFileName ?? 'Photo du RCCM',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: _rccmPhotoFileName != null ? color : AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _rccmPhotoFileName != null 
                                          ? 'Document téléchargé avec succès'
                                          : 'Télécharger une photo claire',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                _rccmPhotoFileName != null ? Icons.edit_rounded : Icons.arrow_forward_ios_rounded,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    
                    // Photos du local (si garage professionnel)
                    if (_hasProfessionalLocation) ...[
                      const Text(
                        'Photos du local',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Ajoutez des photos de votre local professionnel',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Bouton d'upload de photos
                      InkWell(
                        onTap: () {
                          // TODO: Implémenter l'upload de photos
                          setState(() {
                            if (_locationPhotos.isEmpty) {
                              _locationPhotos.addAll(['photo1.jpg', 'photo2.jpg', 'photo3.jpg']);
                            }
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Upload de photos - En développement'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _locationPhotos.isNotEmpty ? color : AppColors.divider,
                              width: _locationPhotos.isNotEmpty ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: (_locationPhotos.isNotEmpty ? color : AppColors.textSecondary).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _locationPhotos.isNotEmpty ? Icons.check_circle_rounded : Icons.add_photo_alternate_rounded,
                                  color: _locationPhotos.isNotEmpty ? color : AppColors.textSecondary,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _locationPhotos.isEmpty 
                                          ? 'Ajouter des photos du local'
                                          : '${_locationPhotos.length} photo(s) ajoutée(s)',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: _locationPhotos.isNotEmpty ? color : AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _locationPhotos.isEmpty 
                                          ? 'Façade, intérieur, équipements'
                                          : 'Cliquez pour modifier',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                _locationPhotos.isNotEmpty ? Icons.edit_rounded : Icons.arrow_forward_ios_rounded,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    
                    // Pièce d'identité (TOUJOURS demandée)
                    ...[
                      const Text(
                        'Pièce d\'identité',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Pour votre sécurité et celle de vos clients',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Bouton d'upload de pièce d'identité
                      InkWell(
                        onTap: () {
                          // TODO: Implémenter l'upload de fichier
                          setState(() {
                            _idCardFileName = 'CNI_exemple.pdf';
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Upload de pièce d\'identité - En développement'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _idCardFileName != null ? color : AppColors.divider,
                              width: _idCardFileName != null ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: (_idCardFileName != null ? color : AppColors.textSecondary).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _idCardFileName != null ? Icons.check_circle_rounded : Icons.upload_file_rounded,
                                  color: _idCardFileName != null ? color : AppColors.textSecondary,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _idCardFileName ?? 'Télécharger votre pièce d\'identité',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: _idCardFileName != null ? color : AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _idCardFileName != null 
                                          ? 'Document téléchargé avec succès'
                                          : 'CNI, Passeport, Permis de conduire',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                _idCardFileName != null ? Icons.edit_rounded : Icons.arrow_forward_ios_rounded,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    
                    // Services proposés
                    const Text(
                      'Services proposés',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Sélectionnez les services que vous proposez',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Liste des services
                    _buildServicesList(color),
                    
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            await StorageService.setOnboardingCompleted(true);
                            await StorageService.setUserType('provider_${widget.providerType}');
                            
                            if (!context.mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Entreprise enregistrée avec succès !'),
                                backgroundColor: AppColors.success,
                              ),
                            );
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const DownloadProScreen(),
                              ),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: color,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Enregistrer',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(Color color) {
    return Container(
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
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getProviderIcon(),
                  size: 60,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _getProviderTitle(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Créez votre profil professionnel',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.white.withOpacity(0.9),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color color,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: color),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: color, width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Ce champ est requis';
        }
        return null;
      },
    );
  }

  Widget _buildServicesList(Color color) {
    final services = _getAvailableServices();
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Services prédéfinis
          ...services.map((service) => CheckboxListTile(
            title: Text(
              service,
              style: const TextStyle(fontSize: 15),
            ),
            value: _selectedServices.contains(service),
            activeColor: color,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            onChanged: (bool? value) {
              setState(() {
                if (value == true) {
                  _selectedServices.add(service);
                } else {
                  _selectedServices.remove(service);
                }
              });
            },
          )),
          
          const Divider(height: 24),
          
          // Option "Autre"
          CheckboxListTile(
            title: const Text(
              'Autre',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            value: _hasOtherService,
            activeColor: color,
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            onChanged: (bool? value) {
              setState(() {
                _hasOtherService = value ?? false;
              });
            },
          ),
          
          // Champ texte pour "Autre"
          if (_hasOtherService) ...[
            const SizedBox(height: 12),
            TextFormField(
              controller: _otherServiceController,
              decoration: InputDecoration(
                labelText: 'Précisez le service',
                hintText: 'Ex: Peinture, Sellerie...',
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: color, width: 2),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
