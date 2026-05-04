/// Core constants for the Bangla Finance app.
/// 
/// This file contains all application-wide constants including:
/// - Category definitions (culturally relevant for Bangladesh)
/// - Payment methods (Cash + MFS)
/// - Budget thresholds
/// - App configuration

class AppConstants {
  // App Info
  static const String appName = 'Bangla Finance';
  static const String appVersion = '1.0.0';
  
  // Database
  static const String transactionBox = 'transactions';
  static const String categoryBox = 'categories';
  static const String budgetBox = 'budgets';
  static const String reminderBox = 'reminders';
  static const String userBox = 'users';
  static const String savingsGoalBox = 'savings_goals';
  static const String zakatBox = 'zakat_records';
  static const String settingsBox = 'settings';
  
  // Secure Storage Keys
  static const String pinKey = 'app_pin';
  static const String biometricEnabledKey = 'biometric_enabled';
  static const String isLoggedInKey = 'is_logged_in';
  
  // Budget Alert Thresholds (percentages)
  static const double budgetWarningThreshold = 75.0;
  static const double budgetCriticalThreshold = 90.0;
  static const double budgetExceededThreshold = 100.0;
  
  // Notification IDs
  static const int budgetAlertNotificationId = 1001;
  static const int billReminderNotificationId = 2001;
  
  // Zakat
  static const double zakatPercentage = 2.5; // 2.5% of eligible assets
  
  // Currency
  static const String currencySymbol = '৳';
  static const String currencyCode = 'BDT';
  
  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  
  // Reminder days before due date
  static const int reminderDaysBefore = 3;
  static const int reminderOneDayBefore = 1;
}

/// Transaction types
enum TransactionType {
  income,
  expense,
}

/// Payment methods popular in Bangladesh
enum PaymentMethod {
  cash,
  bKash,
  nagad,
  rocket,
  bank,
}

/// User roles for family mode
enum UserRole {
  admin,
  member,
}

/// Seasonal tags for reminders
enum SeasonalTag {
  ramadan,
  eidUlFitr,
  eidUlAdha,
  pohelaBoishakh,
  monsoon,
  none,
}

/// Pre-loaded categories culturally relevant for Bangladeshi households
class Categories {
  static const List<Map<String, dynamic>> defaultCategories = [
    // Food & Groceries
    {'id': 'bazaar', 'nameEn': 'Bazaar/Rice/Oil', 'nameBn': 'বাজার/চাল/তেল', 'icon': 'shopping_cart', 'type': 'expense'},
    {'id': 'vegetables', 'nameEn': 'Vegetables', 'nameBn': 'সবজি', 'icon': 'local_grocery_store', 'type': 'expense'},
    {'id': 'meat_fish', 'nameEn': 'Meat/Fish', 'nameBn': 'মাছ/মাংস', 'icon': 'set_meal', 'type': 'expense'},
    {'id': 'dining', 'nameEn': 'Dining Out', 'nameBn': 'বাইরে খাওয়া', 'icon': 'restaurant', 'type': 'expense'},
    
    // Transportation
    {'id': 'cng_rickshaw', 'nameEn': 'CNG/Rickshaw', 'nameBn': 'CNG/রিক্সা', 'icon': 'directions_bus', 'type': 'expense'},
    {'id': 'fuel', 'nameEn': 'Fuel', 'nameBn': 'জ্বালানি', 'icon': 'local_gas_station', 'type': 'expense'},
    {'id': 'transport_maintenance', 'nameEn': 'Vehicle Maintenance', 'nameBn': 'গাড়ি রক্ষণাবেক্ষণ', 'icon': 'build', 'type': 'expense'},
    
    // Education
    {'id': 'tuition', 'nameEn': 'Tuition/Exam Fees', 'nameBn': 'টুইশন/পরীক্ষার ফি', 'icon': 'school', 'type': 'expense'},
    {'id': 'books', 'nameEn': 'Books/Stationery', 'nameBn': 'বই/লেখালেখি', 'icon': 'menu_book', 'type': 'expense'},
    
    // Religious
    {'id': 'zakat_fitra', 'nameEn': 'Zakat/Fitra', 'nameBn': 'যাকাত/ফিতরা', 'icon': 'volunteer_activism', 'type': 'expense'},
    {'id': 'mosque', 'nameEn': 'Mosque/Donation', 'nameBn': 'মসজিদ/দান', 'icon': 'mosque', 'type': 'expense'},
    
    // Events & Social
    {'id': 'wedding', 'nameEn': 'Wedding/Gifts', 'nameBn': 'বিয়ে/উপহার', 'icon': 'celebration', 'type': 'expense'},
    {'id': 'eid_visits', 'nameEn': 'Eid/Visits', 'nameBn': 'ঈদ/বেড়াতে যাওয়া', 'icon': 'festival', 'type': 'expense'},
    
    // Healthcare
    {'id': 'doctor', 'nameEn': 'Doctor/Medicine', 'nameBn': 'ডাক্তার/ওষুধ', 'icon': 'local_hospital', 'type': 'expense'},
    {'id': 'health_checkup', 'nameEn': 'Health Checkup', 'nameBn': 'স্বাস্থ্য পরীক্ষা', 'icon': 'monitor_heart', 'type': 'expense'},
    
    // Utilities
    {'id': 'electricity', 'nameEn': 'Electricity (DESCO)', 'nameBn': 'বিদ্যুৎ (ডেসকো)', 'icon': 'bolt', 'type': 'expense'},
    {'id': 'gas', 'nameEn': 'Gas (Titas)', 'nameBn': 'গ্যাস (তিতাস)', 'icon': 'water_drop', 'type': 'expense'},
    {'id': 'water', 'nameEn': 'Water (WASA)', 'nameBn': 'পানি (ওয়াসা)', 'icon': 'opacity', 'type': 'expense'},
    {'id': 'internet', 'nameEn': 'Internet/Mobile', 'nameBn': 'ইন্টারনেট/মোবাইল', 'icon': 'wifi', 'type': 'expense'},
    
    // Housing
    {'id': 'rent', 'nameEn': 'House Rent', 'nameBn': 'বাড়ি ভাড়া', 'icon': 'home', 'type': 'expense'},
    {'id': 'maintenance', 'nameEn': 'Home Maintenance', 'nameBn': 'বাড়ি মেরামত', 'icon': 'home_repair_service', 'type': 'expense'},
    
    // Income Sources
    {'id': 'salary', 'nameEn': 'Salary', 'nameBn': 'বেতন', 'icon': 'work', 'type': 'income'},
    {'id': 'business', 'nameEn': 'Business Income', 'nameBn': 'ব্যবসায়িক আয়', 'icon': 'store', 'type': 'income'},
    {'id': 'remittance', 'nameEn': 'Remittance', 'nameBn': 'রেমিট্যান্স', 'icon': 'send', 'type': 'income'},
    {'id': 'rental_income', 'nameEn': 'Rental Income', 'nameBn': 'ভাড়া আয়', 'icon': 'apartment', 'type': 'income'},
    {'id': 'investment_return', 'nameEn': 'Investment Return', 'nameBn': 'বিনিয়োগ লাভ', 'icon': 'trending_up', 'type': 'income'},
    {'id': 'other_income', 'nameEn': 'Other Income', 'nameBn': 'অন্যান্য আয়', 'icon': 'attach_money', 'type': 'income'},
    
    // Savings & Investment
    {'id': 'dps', 'nameEn': 'DPS', 'nameBn': 'ডিপিএস', 'icon': 'savings', 'type': 'expense'},
    {'id': 'fdr', 'nameEn': 'FDR', 'nameBn': 'এফডিআর', 'icon': 'account_balance', 'type': 'expense'},
    {'id': 'sanchaypatra', 'nameEn': 'Sanchaypatra', 'nameBn': 'সঞ্চয়পত্র', 'icon': 'savings', 'type': 'expense'},
  ];
}

/// Bill types for recurring reminders
class BillTypes {
  static const List<Map<String, dynamic>> defaultBills = [
    {'id': 'rent', 'nameEn': 'House Rent', 'nameBn': 'বাড়ি ভাড়া', 'defaultDay': 1},
    {'id': 'electricity', 'nameEn': 'Electricity Bill', 'nameBn': 'বিদ্যুৎ বিল', 'defaultDay': 7},
    {'id': 'gas', 'nameEn': 'Gas Bill', 'nameBn': 'গ্যাস বিল', 'defaultDay': 10},
    {'id': 'water', 'nameEn': 'Water Bill', 'nameBn': 'পানি বিল', 'defaultDay': 15},
    {'id': 'internet', 'nameEn': 'Internet Bill', 'nameBn': 'ইন্টারনেট বিল', 'defaultDay': 5},
    {'id': 'mobile', 'nameEn': 'Mobile Recharge', 'nameBn': 'মোবাইল রিচার্জ', 'defaultDay': 1},
    {'id': 'school_fees', 'nameEn': 'School Fees', 'nameBn': 'স্কুল ফি', 'defaultDay': 10},
  ];
}
