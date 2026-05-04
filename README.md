# 🇧🇩 Bangla Finance - Personal Finance for Bangladeshi Families

A complete, production-ready offline-first personal finance management app designed specifically for day-to-day household money tracking for Bangladeshi families.

## 📱 Features

### Core MVP Features
- ✅ **Income & Expense Tracking** - Quick-add transactions (<10 seconds)
- ✅ **Budget Management** - Monthly category-wise budget limits with visual progress
- ✅ **Bill Reminders** - Recurring bill notifications (rent, utilities, etc.)
- ✅ **Multi-User Family Mode** - Admin/Member roles with PIN-based switching
- ✅ **Savings Goals** - Track DPS, FDR, Sanchaypatra, Emergency funds
- ✅ **Zakat Calculator** - 2.5% calculation on eligible assets
- ✅ **Reports & Export** - PDF/CSV export, charts, and summaries
- ✅ **Bilingual Support** - Full English + বাংলা (Bengali) toggle

### Bangladesh-Specific Features
- 🇧🇩 Local categories: Bazaar/Rice/Oil, CNG/Rickshaw, Tuition, Zakat/Fitra, Wedding/Eid
- 💰 MFS tracking: Cash, bKash, Nagad, Rocket, Bank
- 📤 Remittance tracker with auto-conversion to BDT
- 🏦 Traditional savings: DPS, FDR, Sanchaypatra with maturity tracking
- 🕌 Zakat calculator with payment logging
- 🎉 Seasonal awareness: Ramadan, Eid, Pohela Boishakh reminders

## 🏗️ Architecture

```
lib/
├── core/                    # Core utilities, constants, theme
│   ├── constants/          # App constants, categories, payment methods
│   ├── theme/              # Material Design 3 theme configuration
│   ├── utils/              # Utility functions (currency, date formatting)
│   └── localization/       # Localization configuration
├── data/                    # Data layer
│   ├── database/           # Hive database service
│   └── repositories/       # Repository implementations
├── domain/                  # Domain layer
│   └── entities/           # Business entities (Transaction, Budget, etc.)
├── presentation/            # UI layer
│   ├── screens/            # All app screens
│   ├── widgets/            # Reusable widgets
│   └── providers/          # Riverpod state management
└── l10n/                    # Localization files (ARB)
```

### Tech Stack
- **Framework**: Flutter (Android-first, iOS-ready)
- **State Management**: Riverpod
- **Local Database**: Hive (fast, offline-first NoSQL)
- **Notifications**: flutter_local_notifications
- **Export**: PDF, CSV with share_plus
- **Security**: flutter_secure_storage, local_auth

## 🚀 Getting Started

### Prerequisites
- Flutter SDK >= 3.5.0
- Dart SDK >= 3.5.0
- Android Studio / VS Code
- Android SDK (for Android builds)

### Installation

1. **Navigate to project directory**
```bash
cd /workspace
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Generate localization code**
```bash
flutter gen-l10n
```

4. **Run the app**
```bash
flutter run
```

### Build for Production

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

## 📦 Dependencies

### Production Dependencies
- `flutter_riverpod` ^2.4.9 - State management
- `hive` ^2.2.3 - Local database
- `hive_flutter` ^1.1.0 - Hive Flutter integration
- `flutter_local_notifications` ^16.3.2 - Local notifications
- `pdf` ^3.10.7 - PDF generation
- `csv` ^5.1.1 - CSV export
- `fl_chart` ^0.66.0 - Charts and graphs
- `intl` ^0.19.0 - Internationalization
- `equatable` ^2.0.5 - Value equality

### Development Dependencies
- `build_runner` ^2.4.8 - Code generation
- `riverpod_generator` ^2.3.9 - Riverpod code generation
- `flutter_lints` ^4.0.0 - Linting rules

## 🔒 Security & Privacy

- **Offline-First**: All data stored locally on device
- **No Cloud Required**: Zero mandatory cloud sync
- **App Lock**: 4-digit PIN or biometric authentication
- **No Telemetry**: Zero analytics, zero ads
- **Privacy-Compliant**: No data leaves the device without user consent

### Phase 2 (Future Enhancements)
- [ ] Cloud sync via Firebase/Supabase (optional)
- [ ] SMS parsing for automatic transaction detection
- [ ] MFS API integration (bKash, Nagad)
- [ ] Encrypted backups
- [ ] Proper cryptographic PIN hashing

## 📱 Screen Flow

```
Onboarding → Dashboard → [Transactions, Budgets, Reports, Settings]
    ↓
Language Selection → PIN Setup → Dashboard
```

### Navigation Structure
- **Home/Dashboard**: Today's summary, monthly overview, quick actions
- **Transactions**: Add/Edit/Delete transactions, search, filter
- **Budgets**: Set monthly budgets, track progress, alerts
- **Reports**: Charts, export to PDF/CSV
- **Settings**: Language, theme, app lock, backup/restore

## 🎨 UI/UX Guidelines

- Material Design 3
- High contrast for accessibility
- Large touch targets (48x48 minimum)
- Color coding: Income (green), Expense (red), Savings (blue)
- Icons + text labels for low-literacy users
- Optimized for 2GB RAM devices

## 🌍 Localization

Supported languages:
- English (en)
- Bengali/Bangla (bn)

To add more languages:
1. Create new ARB file in `lib/l10n/app_<locale>.arb`
2. Run `flutter gen-l10n`
3. Update supported locales in `main.dart`

## 🔧 Configuration

### App Constants
Edit `lib/core/constants/app_constants.dart` to customize:
- Category lists
- Payment methods
- Budget thresholds
- Notification settings

### Theme
Edit `lib/core/theme/app_theme.dart` to customize:
- Colors
- Typography
- Component themes

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run with coverage
flutter test --coverage
```

## 📊 Performance Targets

- APK Size: < 20MB
- Cold Start: < 2 seconds
- Memory Usage: < 100MB
- Supports Android 5.0+ (API 21+)

## 🔐 Offline-First Design Notes

This app is designed to work completely offline:

1. **All data is stored locally** using Hive NoSQL database
2. **No network calls** are made for core functionality
3. **Instant access** to all features without internet
4. **Backup/Export** allows manual data transfer

### When Internet IS Available (Phase 2):
- Optional cloud backup to Google Drive/Dropbox
- Optional cloud sync across devices
- SMS parsing for automatic transaction capture

## 🐛 Troubleshooting

### Common Issues

**Issue**: Localization not working
```bash
flutter clean
flutter pub get
flutter gen-l10n
```

**Issue**: Hive database errors
```dart
// Clear app data or reinstall
await Hive.deleteBoxFromDisk('box_name');
```

**Issue**: Build fails after adding dependencies
```bash
flutter clean
flutter pub get
flutter run
```

## 📝 License

This project is licensed under the MIT License.

## 👥 Contributing

Contributions are welcome! Please follow these guidelines:
1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📞 Support

For issues and feature requests, please use the GitHub issue tracker.

---

**Built with ❤️ for Bangladeshi families**

*Offline-First • Private • Secure*
