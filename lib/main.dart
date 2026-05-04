import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'data/database/database_service.dart';
import 'presentation/screens/onboarding/onboarding_screen.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'l10n/generated/app_localizations.dart';

/// Main entry point for Bangla Finance App.
/// 
/// Architecture Overview:
/// - Offline-first: All data stored locally in Hive
/// - Riverpod for state management
/// - Clean Architecture with separation of concerns
/// - Material Design 3 UI
/// 
/// Phase 2 Extensions (commented placeholders):
/// - Cloud sync via Firebase/Supabase
/// - SMS parsing for automatic transaction detection
/// - MFS API integration (bKash, Nagad)
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive database
  await Hive.initFlutter();
  final dbService = DatabaseService();
  await dbService.initialize();
  
  runApp(
    const ProviderScope(
      child: BanglaFinanceApp(),
    ),
  );
}

class BanglaFinanceApp extends ConsumerStatefulWidget {
  const BanglaFinanceApp({super.key});

  @override
  ConsumerState<BanglaFinanceApp> createState() => _BanglaFinanceAppState();
}

class _BanglaFinanceAppState extends ConsumerState<BanglaFinanceApp> {
  Locale _locale = const Locale('en');
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bangla Finance',
      debugShowCheckedModeBanner: false,
      
      // Localization setup
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('bn'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      
      // Theme configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      
      // Routes
      home: const OnboardingScreen(),
      
      // Navigation
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case '/dashboard':
            return MaterialPageRoute(builder: (_) => const DashboardScreen());
          // Add more routes as needed
          default:
            return null;
        }
      },
    );
  }
}

// Note: To change locale from anywhere in the app:
// context.findAncestorStateOfType<_BanglaFinanceAppState>()?._setLocale(Locale('bn'));
// 
// To change theme:
// context.findAncestorStateOfType<_BanglaFinanceAppState>()?._setThemeMode(ThemeMode.dark);
