import '../../domain/entities/budget_entity.dart';
import '../database/database_service.dart';

/// Budget Repository - Data layer for budget operations.
class BudgetRepository {
  final DatabaseService _db = DatabaseService();

  /// Get all budgets
  Future<List<BudgetEntity>> getAllBudgets() async {
    try {
      final box = _db.budgetBox;
      final budgets = <BudgetEntity>[];
      
      for (final key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          budgets.add(BudgetEntity.fromMap(Map<String, dynamic>.from(data)));
        }
      }
      
      return budgets;
    } catch (e) {
      throw Exception('Failed to get budgets: $e');
    }
  }

  /// Get budget for a specific category and month
  Future<BudgetEntity?> getBudgetForCategory(String categoryId, int year, int month) async {
    try {
      final budgets = await getAllBudgets();
      return budgets.firstWhere(
        (b) => b.categoryId == categoryId && b.year == year && b.month == month,
        orElse: () => throw Exception('Budget not found'),
      );
    } catch (e) {
      return null;
    }
  }

  /// Get all budgets for a specific month
  Future<List<BudgetEntity>> getBudgetsForMonth(int year, int month) async {
    try {
      final budgets = await getAllBudgets();
      return budgets.where((b) => b.year == year && b.month == month).toList();
    } catch (e) {
      throw Exception('Failed to get monthly budgets: $e');
    }
  }

  /// Set or update a budget
  Future<void> setBudget(BudgetEntity budget) async {
    try {
      await _db.budgetBox.put(budget.id, budget.toMap());
    } catch (e) {
      throw Exception('Failed to set budget: $e');
    }
  }

  /// Delete a budget
  Future<void> deleteBudget(String id) async {
    try {
      await _db.budgetBox.delete(id);
    } catch (e) {
      throw Exception('Failed to delete budget: $e');
    }
  }

  /// Delete all budgets for a month
  Future<void> deleteBudgetsForMonth(int year, int month) async {
    try {
      final budgets = await getBudgetsForMonth(year, month);
      for (final budget in budgets) {
        await deleteBudget(budget.id);
      }
    } catch (e) {
      throw Exception('Failed to delete monthly budgets: $e');
    }
  }
}

/// Bill Reminder Repository - Data layer for bill reminder operations.
class BillReminderRepository {
  final DatabaseService _db = DatabaseService();

  /// Get all reminders
  Future<List<BillReminderEntity>> getAllReminders() async {
    try {
      final box = _db.reminderBox;
      final reminders = <BillReminderEntity>[];
      
      for (final key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          reminders.add(BillReminderEntity.fromMap(Map<String, dynamic>.from(data)));
        }
      }
      
      return reminders;
    } catch (e) {
      throw Exception('Failed to get reminders: $e');
    }
  }

  /// Get enabled reminders only
  Future<List<BillReminderEntity>> getEnabledReminders() async {
    try {
      final reminders = await getAllReminders();
      return reminders.where((r) => r.isEnabled).toList();
    } catch (e) {
      throw Exception('Failed to get enabled reminders: $e');
    }
  }

  /// Add a new reminder
  Future<void> addReminder(BillReminderEntity reminder) async {
    try {
      await _db.reminderBox.put(reminder.id, reminder.toMap());
    } catch (e) {
      throw Exception('Failed to add reminder: $e');
    }
  }

  /// Update a reminder
  Future<void> updateReminder(BillReminderEntity reminder) async {
    try {
      final updated = reminder.copyWith(updatedAt: DateTime.now());
      await _db.reminderBox.put(reminder.id, updated.toMap());
    } catch (e) {
      throw Exception('Failed to update reminder: $e');
    }
  }

  /// Delete a reminder
  Future<void> deleteReminder(String id) async {
    try {
      await _db.reminderBox.delete(id);
    } catch (e) {
      throw Exception('Failed to delete reminder: $e');
    }
  }

  /// Toggle reminder enabled state
  Future<void> toggleReminder(String id, bool isEnabled) async {
    try {
      final reminder = await _getReminderById(id);
      if (reminder != null) {
        await updateReminder(reminder.copyWith(isEnabled: isEnabled));
      }
    } catch (e) {
      throw Exception('Failed to toggle reminder: $e');
    }
  }

  Future<BillReminderEntity?> _getReminderById(String id) async {
    final data = _db.reminderBox.get(id);
    if (data == null) return null;
    return BillReminderEntity.fromMap(Map<String, dynamic>.from(data));
  }
}

/// Savings Goal Repository - Data layer for savings goal operations.
class SavingsGoalRepository {
  final DatabaseService _db = DatabaseService();

  /// Get all savings goals
  Future<List<SavingsGoalEntity>> getAllGoals() async {
    try {
      final box = _db.savingsGoalBox;
      final goals = <SavingsGoalEntity>[];
      
      for (final key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          goals.add(SavingsGoalEntity.fromMap(Map<String, dynamic>.from(data)));
        }
      }
      
      return goals;
    } catch (e) {
      throw Exception('Failed to get savings goals: $e');
    }
  }

  /// Get goal by ID
  Future<SavingsGoalEntity?> getGoalById(String id) async {
    try {
      final data = _db.savingsGoalBox.get(id);
      if (data == null) return null;
      return SavingsGoalEntity.fromMap(Map<String, dynamic>.from(data));
    } catch (e) {
      throw Exception('Failed to get goal: $e');
    }
  }

  /// Add a new goal
  Future<void> addGoal(SavingsGoalEntity goal) async {
    try {
      await _db.savingsGoalBox.put(goal.id, goal.toMap());
    } catch (e) {
      throw Exception('Failed to add goal: $e');
    }
  }

  /// Update a goal
  Future<void> updateGoal(SavingsGoalEntity goal) async {
    try {
      final updated = goal.copyWith(updatedAt: DateTime.now());
      await _db.savingsGoalBox.put(goal.id, updated.toMap());
    } catch (e) {
      throw Exception('Failed to update goal: $e');
    }
  }

  /// Add funds to a goal
  Future<void> addFundsToGoal(String id, double amount) async {
    try {
      final goal = await getGoalById(id);
      if (goal != null) {
        await updateGoal(goal.copyWith(
          currentAmount: goal.currentAmount + amount,
        ));
      }
    } catch (e) {
      throw Exception('Failed to add funds to goal: $e');
    }
  }

  /// Delete a goal
  Future<void> deleteGoal(String id) async {
    try {
      await _db.savingsGoalBox.delete(id);
    } catch (e) {
      throw Exception('Failed to delete goal: $e');
    }
  }
}

/// Zakat Repository - Data layer for zakat record operations.
class ZakatRepository {
  final DatabaseService _db = DatabaseService();

  /// Get all zakat records
  Future<List<ZakatRecordEntity>> getAllRecords() async {
    try {
      final box = _db.zakatBox;
      final records = <ZakatRecordEntity>[];
      
      for (final key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          records.add(ZakatRecordEntity.fromMap(Map<String, dynamic>.from(data)));
        }
      }
      
      // Sort by payment date descending
      records.sort((a, b) => b.paymentDate.compareTo(a.paymentDate));
      return records;
    } catch (e) {
      throw Exception('Failed to get zakat records: $e');
    }
  }

  /// Get total zakat paid in a year
  Future<double> getTotalZakatForYear(int year) async {
    try {
      final records = await getAllRecords();
      return records
          .where((r) => r.paymentDate.year == year)
          .fold(0.0, (sum, r) => sum + r.zakatAmount);
    } catch (e) {
      throw Exception('Failed to calculate total zakat: $e');
    }
  }

  /// Add a zakat record
  Future<void> addRecord(ZakatRecordEntity record) async {
    try {
      await _db.zakatBox.put(record.id, record.toMap());
    } catch (e) {
      throw Exception('Failed to add zakat record: $e');
    }
  }

  /// Delete a zakat record
  Future<void> deleteRecord(String id) async {
    try {
      await _db.zakatBox.delete(id);
    } catch (e) {
      throw Exception('Failed to delete zakat record: $e');
    }
  }
}

/// Family Member Repository - Data layer for family member operations.
class FamilyMemberRepository {
  final DatabaseService _db = DatabaseService();

  /// Get all family members
  Future<List<FamilyMemberEntity>> getAllMembers() async {
    try {
      final box = _db.userBox;
      final members = <FamilyMemberEntity>[];
      
      for (final key in box.keys) {
        final data = box.get(key);
        if (data != null) {
          members.add(FamilyMemberEntity.fromMap(Map<String, dynamic>.from(data)));
        }
      }
      
      return members;
    } catch (e) {
      throw Exception('Failed to get family members: $e');
    }
  }

  /// Get admin member
  Future<FamilyMemberEntity?> getAdmin() async {
    try {
      final members = await getAllMembers();
      return members.firstWhere((m) => m.isAdmin, orElse: () => throw Exception('No admin found'));
    } catch (e) {
      return null;
    }
  }

  /// Add a family member
  Future<void> addMember(FamilyMemberEntity member) async {
    try {
      await _db.userBox.put(member.id, member.toMap());
    } catch (e) {
      throw Exception('Failed to add family member: $e');
    }
  }

  /// Update a family member
  Future<void> updateMember(FamilyMemberEntity member) async {
    try {
      await _db.userBox.put(member.id, member.toMap());
    } catch (e) {
      throw Exception('Failed to update family member: $e');
    }
  }

  /// Delete a family member
  Future<void> deleteMember(String id) async {
    try {
      await _db.userBox.delete(id);
    } catch (e) {
      throw Exception('Failed to delete family member: $e');
    }
  }

  /// Verify PIN for a member
  Future<bool> verifyPin(String memberId, String pin) async {
    try {
      final member = await _getMemberById(memberId);
      if (member == null || member.pinHash == null) return false;
      // Simple hash comparison (Phase 2: Use proper hashing)
      return member.pinHash == _simpleHash(pin);
    } catch (e) {
      return false;
    }
  }

  /// Set PIN for a member
  Future<void> setPin(String memberId, String pin) async {
    try {
      final member = await _getMemberById(memberId);
      if (member != null) {
        await updateMember(member.copyWith(pinHash: _simpleHash(pin)));
      }
    } catch (e) {
      throw Exception('Failed to set PIN: $e');
    }
  }

  Future<FamilyMemberEntity?> _getMemberById(String id) async {
    final data = _db.userBox.get(id);
    if (data == null) return null;
    return FamilyMemberEntity.fromMap(Map<String, dynamic>.from(data));
  }

  /// Simple hash function for PIN (Phase 2: Use proper cryptographic hash)
  String _simpleHash(String input) {
    return input.hashCode.toString();
  }
}
