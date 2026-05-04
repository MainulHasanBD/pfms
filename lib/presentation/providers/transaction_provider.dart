import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/transaction_repository.dart';
import '../../domain/entities/transaction_entity.dart';

/// Transaction State for managing transaction-related UI state.
class TransactionState {
  final List<TransactionEntity> transactions;
  final bool isLoading;
  final String? error;
  final int selectedYear;
  final int selectedMonth;

  const TransactionState({
    this.transactions = const [],
    this.isLoading = false,
    this.error,
    this.selectedYear = 2024,
    this.selectedMonth = 1,
  });

  TransactionState copyWith({
    List<TransactionEntity>? transactions,
    bool? isLoading,
    String? error,
    int? selectedYear,
    int? selectedMonth,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      selectedYear: selectedYear ?? this.selectedYear,
      selectedMonth: selectedMonth ?? this.selectedMonth,
    );
  }

  /// Get total income for current month
  double get totalIncome {
    return transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Get total expense for current month
  double get totalExpense {
    return transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Get balance for current month
  double get balance => totalIncome - totalExpense;

  /// Get today's transactions
  List<TransactionEntity> get todayTransactions {
    final now = DateTime.now();
    return transactions.where((t) => 
      t.date.year == now.year && 
      t.date.month == now.month && 
      t.date.day == now.day
    ).toList();
  }

  /// Get today's income
  double get todayIncome {
    return todayTransactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  /// Get today's expense
  double get todayExpense {
    return todayTransactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }
}

/// Provider for TransactionRepository
final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepository();
});

/// StateNotifier for managing transaction state
class TransactionNotifier extends StateNotifier<TransactionState> {
  final TransactionRepository _repository;

  TransactionNotifier(this._repository) : super(const TransactionState()) {
    loadTransactions();
  }

  /// Load all transactions for current month
  Future<void> loadTransactions() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      
      final now = DateTime.now();
      final transactions = await _repository.getTransactionsByMonth(
        state.selectedYear,
        state.selectedMonth,
      );
      
      state = state.copyWith(
        transactions: transactions,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Add a new transaction
  Future<void> addTransaction(TransactionEntity transaction) async {
    try {
      await _repository.addTransaction(transaction);
      await loadTransactions(); // Reload to reflect changes
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// Update an existing transaction
  Future<void> updateTransaction(TransactionEntity transaction) async {
    try {
      await _repository.updateTransaction(transaction);
      await loadTransactions();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// Delete a transaction
  Future<void> deleteTransaction(String id) async {
    try {
      await _repository.deleteTransaction(id);
      await loadTransactions();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// Change selected month/year
  void setMonth(int year, int month) {
    state = state.copyWith(
      selectedYear: year,
      selectedMonth: month,
    );
    loadTransactions();
  }

  /// Search transactions
  Future<void> searchTransactions(String query) async {
    if (query.isEmpty) {
      await loadTransactions();
      return;
    }

    try {
      state = state.copyWith(isLoading: true);
      final results = await _repository.searchTransactions(query);
      state = state.copyWith(
        transactions: results,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }
}

/// Provider for TransactionNotifier
final transactionNotifierProvider = StateNotifierProvider<TransactionNotifier, TransactionState>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  return TransactionNotifier(repository);
});

/// Provider for getting today's summary
final todaySummaryProvider = Provider<Map<String, double>>((ref) {
  final state = ref.watch(transactionNotifierProvider);
  return {
    'income': state.todayIncome,
    'expense': state.todayExpense,
    'balance': state.todayIncome - state.todayExpense,
  };
});

/// Provider for monthly summary
final monthlySummaryProvider = Provider<Map<String, double>>((ref) {
  final state = ref.watch(transactionNotifierProvider);
  return {
    'income': state.totalIncome,
    'expense': state.totalExpense,
    'balance': state.balance,
  };
});

/// Provider for expenses by category
final expensesByCategoryProvider = FutureProvider<Map<String, double>>((ref) async {
  final repository = ref.watch(transactionRepositoryProvider);
  final state = ref.watch(transactionNotifierProvider);
  return repository.getExpensesByCategory(state.selectedYear, state.selectedMonth);
});
