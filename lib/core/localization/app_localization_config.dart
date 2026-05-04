import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Localization configuration for the Bangla Finance app.
/// 
/// Supports:
/// - English (en)
/// - Bengali/Bangla (bn)
/// 
/// Auto-detects system locale and falls back to English.

class AppLocalizationConfig {
  /// Supported locales
  static const List<Locale> supportedLocales = [
    Locale('en'), // English
    Locale('bn'), // Bengali
  ];
  
  /// Fallback locale
  static const Locale fallbackLocale = Locale('en');
  
  /// Get localized app name
  static String getLocalizedAppName(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return localizations?.appName ?? 'Bangla Finance';
  }
  
  /// Check if current locale is Bengali
  static bool isBengali(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return locale.languageCode == 'bn';
  }
  
  /// Toggle between English and Bengali
  static Locale toggleLocale(Locale currentLocale) {
    if (currentLocale.languageCode == 'bn') {
      return const Locale('en');
    }
    return const Locale('bn');
  }
}

// Note: The actual translation strings are in lib/l10n/app_en.arb and lib/l10n/app_bn.arb
// These files need to be created with all translatable strings.
// 
// To generate localization code, run:
// flutter gen-l10n
//
// Configuration in pubspec.yaml enables automatic generation.
