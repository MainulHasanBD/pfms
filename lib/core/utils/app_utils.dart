import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Utility functions for the Bangla Finance app.
/// 
/// Includes:
/// - Currency formatting (BDT with ৳ symbol)
/// - Date formatting
/// - Number formatting
/// - Validation helpers

class AppUtils {
  /// Format amount in BDT with proper localization
  static String formatCurrency(double amount, {bool showSymbol = true}) {
    final formatter = NumberFormat('#,##,##0', 'en_BD');
    final formatted = formatter.format(amount.abs());
    
    if (showSymbol) {
      return '৳$formatted';
    }
    return formatted;
  }
  
  /// Format amount with sign (+/-) for income/expense
  static String formatAmountWithSign(double amount, {bool showSymbol = true}) {
    final formatted = formatCurrency(amount, showSymbol: showSymbol);
    if (amount >= 0) {
      return '+$formatted';
    }
    return '-$formatted';
  }
  
  /// Format date to dd/MM/yyyy
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }
  
  /// Format date to dd MMM, yyyy
  static String formatDateLong(DateTime date) {
    return DateFormat('dd MMM, yyyy').format(date);
  }
  
  /// Format date to relative (Today, Yesterday, etc.)
  static String formatRelativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    if (dateOnly == today) {
      return 'Today';
    } else if (dateOnly == yesterday) {
      return 'Yesterday';
    } else {
      return formatDate(date);
    }
  }
  
  /// Format date and time
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }
  
  /// Get month name
  static String getMonthName(int month) {
    return DateFormat('MMMM').format(DateTime(2024, month));
  }
  
  /// Get month-year string
  static String getMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy').format(date);
  }
  
  /// Validate amount input
  static bool isValidAmount(String value) {
    if (value.isEmpty) return false;
    final amount = double.tryParse(value);
    return amount != null && amount > 0;
  }
  
  /// Parse amount from string (handles both . and , as decimal separator)
  static double parseAmount(String value) {
    // Replace comma with dot for parsing
    final normalized = value.replaceAll(',', '.');
    return double.tryParse(normalized) ?? 0.0;
  }
  
  /// Calculate percentage
  static double calculatePercentage(double part, double whole) {
    if (whole == 0) return 0;
    return (part / whole) * 100;
  }
  
  /// Get color based on budget usage percentage
  static Color getBudgetProgressColor(double percentage) {
    if (percentage >= 100) {
      return const Color(0xFFC62828); // Red - exceeded
    } else if (percentage >= 90) {
      return const Color(0xFFD32F2F); // Dark red - critical
    } else if (percentage >= 75) {
      return const Color(0xFFFFA000); // Orange - warning
    } else {
      return const Color(0xFF2E7D32); // Green - safe
    }
  }
  
  /// Generate a simple ID
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
  
  /// Check if date is in current month
  static bool isCurrentMonth(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month;
  }
  
  /// Get first day of month
  static DateTime getFirstDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }
  
  /// Get last day of month
  static DateTime getLastDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }
  
  /// Get days remaining in month
  static int getDaysRemainingInMonth(DateTime date) {
    final lastDay = getLastDayOfMonth(date);
    return lastDay.difference(date).inDays + 1;
  }
  
  /// Calculate Zakat (2.5% of eligible assets)
  static double calculateZakat(double totalAssets) {
    return totalAssets * 0.025;
  }
  
  /// Simple interest calculation for DPS/FDR
  static double calculateSimpleInterest({
    required double principal,
    required double rate,
    required int years,
  }) {
    return (principal * rate * years) / 100;
  }
  
  /// Future value with simple interest
  static double calculateFutureValue({
    required double principal,
    required double rate,
    required int years,
  }) {
    return principal + calculateSimpleInterest(
      principal: principal,
      rate: rate,
      years: years,
    );
  }
}

/// Extension methods for DateTime
extension DateTimeExtension on DateTime {
  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }
  
  /// Check if date is in current month
  bool get isCurrentMonth {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }
  
  /// Get start of day
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }
  
  /// Get end of day
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }
  
  /// Get start of month
  DateTime get startOfMonth {
    return DateTime(year, month, 1);
  }
  
  /// Get end of month
  DateTime get endOfMonth {
    return DateTime(year, month + 1, 0, 23, 59, 59, 999);
  }
}

/// Extension methods for num (int/double)
extension NumExtension on num {
  /// Format as currency
  String get toCurrency => AppUtils.formatCurrency(toDouble());
  
  /// Format as currency with sign
  String get toCurrencyWithSign => AppUtils.formatAmountWithSign(toDouble());
  
  /// Format as percentage
  String get toPercentage => '${toStringAsFixed(1)}%';
}
