import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/gradient_button.dart';
import '../providers/onboarding_provider.dart';

class ProfileSetupScreen extends StatefulWidget {
  final String userType;
  
  const ProfileSetupScreen({
    super.key,
    required this.userType,
  });

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final PageController _pageController = PageController();
  final Map<int, TextEditingController> _controllers = {};
  int _currentQuestionIndex = 0;
  
  @override
  void initState() {
    super.initState();
    final provider = context.read<OnboardingProvider>();
    final questions = provider.getQuestionsForUserType();
    for (int i = 0; i < questions.length; i++) {
      _controllers[i] = TextEditingController();
    }
  }
  
  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8F9FE), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Consumer<OnboardingProvider>(
            builder: (context, provider, _) {
              final questions = provider.getQuestionsForUserType();
              
              return Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (_currentQuestionIndex > 0) {
                              setState(() {
                                _currentQuestionIndex--;
                              });
                              _pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              context.pop();
                            }
                          },
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Configuration du profil',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${_currentQuestionIndex + 1}/${questions.length}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Progress Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: (_currentQuestionIndex + 1) / questions.length,
                        minHeight: 8,
                        backgroundColor: AppColors.border,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Questions
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: questions.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentQuestionIndex = index;
                        });
                      },
                      itemBuilder: (context, index) {
                        return _buildQuestionPage(
                          questions[index],
                          index,
                          provider,
                        );
                      },
                    ),
                  ),
                  
                  // Bottom Button
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: GradientButton(
                      text: _currentQuestionIndex == questions.length - 1
                          ? 'Terminer'
                          : 'Suivant',
                      onPressed: () async {
                        final answer = _controllers[_currentQuestionIndex]?.text ?? '';
                        if (answer.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Veuillez répondre à la question'),
                              backgroundColor: AppColors.error,
                            ),
                          );
                          return;
                        }
                        
                        provider.updateProfileData(
                          'question_$_currentQuestionIndex',
                          answer,
                        );
                        
                        if (_currentQuestionIndex == questions.length - 1) {
                          await provider.completeOnboarding();
                          if (context.mounted) {
                            context.go('/register');
                          }
                        } else {
                          setState(() {
                            _currentQuestionIndex++;
                          });
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionPage(
    String question,
    int index,
    OnboardingProvider provider,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    question,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          TextField(
            controller: _controllers[index],
            decoration: InputDecoration(
              hintText: 'Votre réponse...',
              prefixIcon: Icon(
                _getIconForQuestion(index),
                color: AppColors.primary,
              ),
            ),
            style: const TextStyle(fontSize: 16),
            textCapitalization: TextCapitalization.sentences,
            maxLines: _isLongAnswer(index) ? 3 : 1,
          ),
        ],
      ),
    );
  }

  IconData _getIconForQuestion(int index) {
    switch (index) {
      case 0:
        return Icons.label_rounded;
      case 1:
        return Icons.location_on_rounded;
      case 2:
        return Icons.category_rounded;
      case 3:
        return Icons.access_time_rounded;
      case 4:
        return Icons.info_rounded;
      default:
        return Icons.edit_rounded;
    }
  }

  bool _isLongAnswer(int index) {
    return index == 1 || index == 2; // Address and specialties
  }
}

