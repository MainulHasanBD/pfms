import 'package:flutter/material.dart';

/// Onboarding Screen - First-time user setup.
/// 
/// This screen handles:
/// - Welcome message
/// - Language selection (EN/BN)
/// - PIN setup for app lock
/// - Family member setup (Admin creation)
/// 
/// After onboarding, user is directed to Dashboard.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentStep = 0;
  Locale _selectedLocale = const Locale('en');
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  final _nameController = TextEditingController();
  
  bool _isProcessing = false;

  @override
  void dispose() {
    _pinController.dispose();
    _confirmPinController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),
              
              // App Logo/Icon
              Icon(
                Icons.account_balance_wallet,
                size: 100,
                color: Theme.of(context).colorScheme.primary,
              ),
              
              const SizedBox(height: 24),
              
              // App Name
              Text(
                'বাংলা ফিন্যান্স',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'Bangla Finance',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              
              const SizedBox(height: 48),
              
              // Step indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: index == _currentStep
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey[300],
                  ),
                )),
              ),
              
              const SizedBox(height: 48),
              
              // Step content
              Expanded(
                child: _buildStepContent(),
              ),
              
              // Navigation buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentStep > 0)
                    TextButton(
                      onPressed: () => setState(() => _currentStep--),
                      child: const Text('Back'),
                    )
                  else
                    const SizedBox.shrink(),
                  
                  ElevatedButton(
                    onPressed: _isProcessing ? null : _nextStep,
                    child: Text(_currentStep == 2 ? 'Get Started' : 'Next'),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildWelcomeStep();
      case 1:
        return _buildLanguageStep();
      case 2:
        return _buildPinSetupStep();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildWelcomeStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.family_restroom,
          size: 80,
          color: Theme.of(context).colorScheme.secondary,
        ),
        const SizedBox(height: 24),
        Text(
          'Family Finance Made Simple',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          'Track income & expenses, manage budgets,\nand save for your family\'s future.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        Text(
          'Offline-First • Private • Secure',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Select Language / ভাষা নির্বাচন করুন',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 32),
        
        Card(
          elevation: 2,
          child: ListTile(
            leading: const Text('🇬🇧', style: TextStyle(fontSize: 32)),
            title: const Text('English'),
            subtitle: const Text('English'),
            trailing: Radio<Locale>(
              value: const Locale('en'),
              groupValue: _selectedLocale,
              onChanged: (value) {
                setState(() => _selectedLocale = value!);
              },
            ),
            onTap: () {
              setState(() => _selectedLocale = const Locale('en'));
            },
          ),
        ),
        
        const SizedBox(height: 16),
        
        Card(
          elevation: 2,
          child: ListTile(
            leading: const Text('🇧🇩', style: TextStyle(fontSize: 32)),
            title: const Text('বাংলা'),
            subtitle: const Text('Bengali'),
            trailing: Radio<Locale>(
              value: const Locale('bn'),
              groupValue: _selectedLocale,
              onChanged: (value) {
                setState(() => _selectedLocale = value!);
              },
            ),
            onTap: () {
              setState(() => _selectedLocale = const Locale('bn'));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPinSetupStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.lock_outline,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 24),
        
        Text(
          'Set Up PIN',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        
        Text(
          'Secure your app with a 4-digit PIN',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 32),
        
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: 'Your Name',
            prefixIcon: Icon(Icons.person),
          ),
          keyboardType: TextInputType.name,
        ),
        
        const SizedBox(height: 16),
        
        TextField(
          controller: _pinController,
          decoration: const InputDecoration(
            labelText: 'Enter PIN',
            prefixIcon: Icon(Icons.pin),
          ),
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
        ),
        
        const SizedBox(height: 16),
        
        TextField(
          controller: _confirmPinController,
          decoration: const InputDecoration(
            labelText: 'Confirm PIN',
            prefixIcon: Icon(Icons.check_circle_outline),
          ),
          keyboardType: TextInputType.number,
          maxLength: 4,
          obscureText: true,
        ),
        
        if (_pinController.text.isNotEmpty && 
            _confirmPinController.text.isNotEmpty &&
            _pinController.text != _confirmPinController.text)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              'PINs do not match',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
      ],
    );
  }

  void _nextStep() async {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
    } else {
      // Validate and complete onboarding
      if (_nameController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter your name')),
        );
        return;
      }
      
      if (_pinController.text.length != 4) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PIN must be 4 digits')),
        );
        return;
      }
      
      if (_pinController.text != _confirmPinController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('PINs do not match')),
        );
        return;
      }
      
      setState(() => _isProcessing = true);
      
      // TODO: Save settings and navigate to dashboard
      // For now, just navigate
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    }
  }
}
