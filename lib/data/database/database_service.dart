import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/budget_entity.dart';

/// Hive Database Service for offline-first data persistence.
/// 
/// This service handles:
/// - Database initialization
/// - Box management
/// - Data migration (Phase 2)
/// - Backup/Restore operations
/// 
/// Architecture Choice: Using Hive over SQLite/Drift because:
/// - Faster read/write for NoSQL document storage
/// - Lower memory footprint (important for 2GB RAM devices)
/// - Simpler API for our use case
/// - Built-in encryption support
class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  bool _isInitialized = false;

  /// Initialize Hive database and open all boxes
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Initialize Hive Flutter
      await Hive.initFlutter();

      // Register adapters (Phase 2: add TypeAdapters for entities)
      // For MVP, we store entities as Maps which Hive can serialize natively

      // Open all boxes
      await Hive.openBox(AppConstants.transactionBox);
      await Hive.openBox(AppConstants.categoryBox);
      await Hive.openBox(AppConstants.budgetBox);
      await Hive.openBox(AppConstants.reminderBox);
      await Hive.openBox(AppConstants.userBox);
      await Hive.openBox(AppConstants.savingsGoalBox);
      await Hive.openBox(AppConstants.zakatBox);
      await Hive.openBox(AppConstants.settingsBox);

      _isInitialized = true;
      
      // Initialize default categories on first run
      await _initializeDefaultCategories();
    } catch (e) {
      throw Exception('Failed to initialize database: $e');
    }
  }

  /// Get a box by name
  Box getBox(String boxName) {
    if (!_isInitialized) {
      throw Exception('Database not initialized. Call initialize() first.');
    }
    return Hive.box(boxName);
  }

  /// Get transactions box
  Box get transactionBox => getBox(AppConstants.transactionBox);

  /// Get categories box
  Box get categoryBox => getBox(AppConstants.categoryBox);

  /// Get budgets box
  Box get budgetBox => getBox(AppConstants.budgetBox);

  /// Get reminders box
  Box get reminderBox => getBox(AppConstants.reminderBox);

  /// Get users box
  Box get userBox => getBox(AppConstants.userBox);

  /// Get savings goals box
  Box get savingsGoalBox => getBox(AppConstants.savingsGoalBox);

  /// Get zakat records box
  Box get zakatBox => getBox(AppConstants.zakatBox);

  /// Get settings box
  Box get settingsBox => getBox(AppConstants.settingsBox);

  /// Initialize default categories if not already present
  Future<void> _initializeDefaultCategories() async {
    if (categoryBox.isEmpty) {
      for (final category in Categories.defaultCategories) {
        await categoryBox.put(category['id'], category);
      }
    }
  }

  /// Clear all data (for reset functionality)
  Future<void> clearAllData() async {
    await transactionBox.clear();
    await budgetBox.clear();
    await reminderBox.clear();
    await savingsGoalBox.clear();
    await zakatBox.clear();
    // Don't clear categories or settings
  }

  /// Export all data to JSON string (for backup)
  String exportData() {
    final data = <String, dynamic>{
      'transactions': transactionBox.toMap(),
      'budgets': budgetBox.toMap(),
      'reminders': reminderBox.toMap(),
      'savings_goals': savingsGoalBox.toMap(),
      'zakat_records': zakatBox.toMap(),
      'exported_at': DateTime.now().toIso8601String(),
    };
    
    // Note: In production, consider encrypting this data
    return data.toString();
  }

  /// Import data from JSON string (for restore)
  Future<void> importData(String jsonData) async {
    // Phase 2: Implement proper JSON parsing and import
    // TODO: Parse JSON and restore data to boxes
    // Warning: This will overwrite existing data
  }

  /// Close all boxes
  Future<void> close() async {
    await Hive.close();
    _isInitialized = false;
  }
}
