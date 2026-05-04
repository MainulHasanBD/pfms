import '../../domain/entities/transaction_entity.dart';
import '../database/database_service.dart';

/// Transaction Repository - Data layer for transaction operations.
/// 
/// This repository handles all CRUD operations for transactions,
/// providing a clean interface between the domain layer and data source.
/// 
/// Offline-First Design:
/// - All operations work on local Hive database
/// - No network calls required
/// - Phase 2: Add cloud sync capability here
class TransactionRepository {
  final DatabaseService _db = DatabaseService();

  /// Get all transactions
  Future<List<TransactionEntity>> getAllTransactions() async {
    try {
      final box = _db.transactionBox;
      final transactions = <TransactionEntity>[];
      
      for (final key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          transactions.add(TransactionEntity.fromMap(Map<String, dynamic>.from(data)));
        }
      }
      
      // Sort by date descending (newest first)
      transactions.sort((a, b) => b.date.compareTo(a.date));
      return transactions;
    } catch (e) {
      throw Exception('Failed to get transactions: $e');
    }
  }

  /// Get transactions for a specific month
  Future<List<TransactionEntity>> getTransactionsByMonth(int year, int month) async {
    try {
      final allTransactions = await getAllTransactions();
      return allTransactions.where((t) => 
        t.date.year == year && t.date.month == month
      ).toList();
    } catch (e) {
      throw Exception('Failed to get monthly transactions: $e');
    }
  }

  /// Get transactions for today
  Future<List<TransactionEntity>> getTodayTransactions() async {
    try {
      final now = DateTime.now();
      return getTransactionsByMonth(now.year, now.month).then(
        (transactions) => transactions.where((t) => t.date.isToday).toList()
      );
    } catch (e) {
      throw Exception('Failed to get today transactions: $e');
    }
  }

  /// Get transaction by ID
  Future<TransactionEntity?> getTransactionById(String id) async {
    try {
      final data = _db.transactionBox.get(id);
      if (data == null) return null;
      return TransactionEntity.fromMap(Map<String, dynamic>.from(data));
    } catch (e) {
      throw Exception('Failed to get transaction: $e');
    }
  }

  /// Add a new transaction
  Future<void> addTransaction(TransactionEntity transaction) async {
    try {
      await _db.transactionBox.put(transaction.id, transaction.toMap());
    } catch (e) {
      throw Exception('Failed to add transaction: $e');
    }
  }

  /// Update an existing transaction
  Future<void> updateTransaction(TransactionEntity transaction) async {
    try {
      final updated = transaction.copyWith(updatedAt: DateTime.now());
      await _db.transactionBox.put(transaction.id, updated.toMap());
    } catch (e) {
      throw Exception('Failed to update transaction: $e');
    }
  }

  /// Delete a transaction
  Future<void> deleteTransaction(String id) async {
    try {
      await _db.transactionBox.delete(id);
    } catch (e) {
      throw Exception('Failed to delete transaction: $e');
    }
  }

  /// Get total income for a month
  Future<double> getTotalIncomeForMonth(int year, int month) async {
    try {
      final transactions = await getTransactionsByMonth(year, month);
      return transactions
          .where((t) => t.type == TransactionType.income)
          .fold(0.0, (sum, t) => sum + t.amount);
    } catch (e) {
      throw Exception('Failed to calculate total income: $e');
    }
  }

  /// Get total expense for a month
  Future<double> getTotalExpenseForMonth(int year, int month) async {
    try {
      final transactions = await getTransactionsByMonth(year, month);
      return transactions
          .where((t) => t.type == TransactionType.expense)
          .fold(0.0, (sum, t) => sum + t.amount);
    } catch (e) {
      throw Exception('Failed to calculate total expense: $e');
    }
  }

  /// Get balance for a month (income - expense)
  Future<double> getBalanceForMonth(int year, int month) async {
    try {
      final income = await getTotalIncomeForMonth(year, month);
      final expense = await getTotalExpenseForMonth(year, month);
      return income - expense;
    } catch (e) {
      throw Exception('Failed to calculate balance: $e');
    }
  }

  /// Get expenses grouped by category for a month
  Future<Map<String, double>> getExpensesByCategory(int year, int month) async {
    try {
      final transactions = await getTransactionsByMonth(year, month);
      final expenses = <String, double>{};
      
      for (final transaction in transactions) {
        if (transaction.type == TransactionType.expense) {
          final current = expenses[transaction.categoryId] ?? 0.0;
          expenses[transaction.categoryId] = current + transaction.amount;
        }
      }
      
      return expenses;
    } catch (e) {
      throw Exception('Failed to get expenses by category: $e');
    }
  }

  /// Get transactions by family member
  Future<List<TransactionEntity>> getTransactionsByMember(String memberId) async {
    try {
      final allTransactions = await getAllTransactions();
      return allTransactions
          .where((t) => t.familyMemberId == memberId)
          .toList();
    } catch (e) {
      throw Exception('Failed to get member transactions: $e');
    }
  }

  /// Search transactions by note
  Future<List<TransactionEntity>> searchTransactions(String query) async {
    try {
      final allTransactions = await getAllTransactions();
      final lowerQuery = query.toLowerCase();
      return allTransactions
          .where((t) => t.note.toLowerCase().contains(lowerQuery))
          .toList();
    } catch (e) {
      throw Exception('Failed to search transactions: $e');
    }
  }

  /// Get remittance transactions only
  Future<List<TransactionEntity>> getRemittanceTransactions() async {
    try {
      final allTransactions = await getAllTransactions();
      return allTransactions
          .where((t) => t.categoryId == 'remittance')
          .toList();
    } catch (e) {
      throw Exception('Failed to get remittance transactions: $e');
    }
  }
}
