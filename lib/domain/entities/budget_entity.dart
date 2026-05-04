import 'package:equatable/equatable.dart';

/// Budget entity for monthly category-wise budget limits.
class BudgetEntity extends Equatable {
  final String id;
  final String categoryId;
  final String categoryNameEn;
  final String categoryNameBn;
  final double limit;
  final int month;
  final int year;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BudgetEntity({
    required this.id,
    required this.categoryId,
    required this.categoryNameEn,
    required this.categoryNameBn,
    required this.limit,
    required this.month,
    required this.year,
    required this.createdAt,
    required this.updatedAt,
  });

  BudgetEntity copyWith({
    String? id,
    String? categoryId,
    String? categoryNameEn,
    String? categoryNameBn,
    double? limit,
    int? month,
    int? year,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BudgetEntity(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      categoryNameEn: categoryNameEn ?? this.categoryNameEn,
      categoryNameBn: categoryNameBn ?? this.categoryNameBn,
      limit: limit ?? this.limit,
      month: month ?? this.month,
      year: year ?? this.year,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoryId': categoryId,
      'categoryNameEn': categoryNameEn,
      'categoryNameBn': categoryNameBn,
      'limit': limit,
      'month': month,
      'year': year,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory BudgetEntity.fromMap(Map<String, dynamic> map) {
    return BudgetEntity(
      id: map['id'] as String,
      categoryId: map['categoryId'] as String,
      categoryNameEn: map['categoryNameEn'] as String,
      categoryNameBn: map['categoryNameBn'] as String,
      limit: (map['limit'] as num).toDouble(),
      month: map['month'] as int,
      year: map['year'] as int,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id,
        categoryId,
        categoryNameEn,
        categoryNameBn,
        limit,
        month,
        year,
        createdAt,
        updatedAt,
      ];
}

/// Bill Reminder entity for recurring bill notifications.
class BillReminderEntity extends Equatable {
  final String id;
  final String titleEn;
  final String titleBn;
  final double? amount; // Optional, can vary monthly
  final int dueDay; // Day of month (1-31)
  final int reminderDaysBefore; // How many days before to remind
  final bool isEnabled;
  final String? categoryId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BillReminderEntity({
    required this.id,
    required this.titleEn,
    required this.titleBn,
    required this.amount,
    required this.dueDay,
    this.reminderDaysBefore = 3,
    this.isEnabled = true,
    this.categoryId,
    required this.createdAt,
    required this.updatedAt,
  });

  BillReminderEntity copyWith({
    String? id,
    String? titleEn,
    String? titleBn,
    double? amount,
    int? dueDay,
    int? reminderDaysBefore,
    bool? isEnabled,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return BillReminderEntity(
      id: id ?? this.id,
      titleEn: titleEn ?? this.titleEn,
      titleBn: titleBn ?? this.titleBn,
      amount: amount ?? this.amount,
      dueDay: dueDay ?? this.dueDay,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      isEnabled: isEnabled ?? this.isEnabled,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titleEn': titleEn,
      'titleBn': titleBn,
      'amount': amount,
      'dueDay': dueDay,
      'reminderDaysBefore': reminderDaysBefore,
      'isEnabled': isEnabled,
      'categoryId': categoryId,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory BillReminderEntity.fromMap(Map<String, dynamic> map) {
    return BillReminderEntity(
      id: map['id'] as String,
      titleEn: map['titleEn'] as String,
      titleBn: map['titleBn'] as String,
      amount: map['amount'] != null ? (map['amount'] as num).toDouble() : null,
      dueDay: map['dueDay'] as int,
      reminderDaysBefore: map['reminderDaysBefore'] as int? ?? 3,
      isEnabled: map['isEnabled'] as bool? ?? true,
      categoryId: map['categoryId'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id,
        titleEn,
        titleBn,
        amount,
        dueDay,
        reminderDaysBefore,
        isEnabled,
        categoryId,
        createdAt,
        updatedAt,
      ];
}

/// Savings Goal entity for tracking savings pots (DPS, FDR, Emergency, etc.)
class SavingsGoalEntity extends Equatable {
  final String id;
  final String nameEn;
  final String nameBn;
  final double targetAmount;
  final double currentAmount;
  final DateTime? maturityDate;
  final double? interestRate; // Annual interest rate
  final String goalType; // dps, fdr, sanchaypatra, emergency, eid, education, wedding
  final DateTime createdAt;
  final DateTime updatedAt;

  const SavingsGoalEntity({
    required this.id,
    required this.nameEn,
    required this.nameBn,
    required this.targetAmount,
    required this.currentAmount,
    this.maturityDate,
    this.interestRate,
    required this.goalType,
    required this.createdAt,
    required this.updatedAt,
  });

  SavingsGoalEntity copyWith({
    String? id,
    String? nameEn,
    String? nameBn,
    double? targetAmount,
    double? currentAmount,
    DateTime? maturityDate,
    double? interestRate,
    String? goalType,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SavingsGoalEntity(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameBn: nameBn ?? this.nameBn,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      maturityDate: maturityDate ?? this.maturityDate,
      interestRate: interestRate ?? this.interestRate,
      goalType: goalType ?? this.goalType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nameEn': nameEn,
      'nameBn': nameBn,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'maturityDate': maturityDate?.toIso8601String(),
      'interestRate': interestRate,
      'goalType': goalType,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory SavingsGoalEntity.fromMap(Map<String, dynamic> map) {
    return SavingsGoalEntity(
      id: map['id'] as String,
      nameEn: map['nameEn'] as String,
      nameBn: map['nameBn'] as String,
      targetAmount: (map['targetAmount'] as num).toDouble(),
      currentAmount: (map['currentAmount'] as num).toDouble(),
      maturityDate: map['maturityDate'] != null 
          ? DateTime.parse(map['maturityDate'] as String) 
          : null,
      interestRate: map['interestRate'] != null 
          ? (map['interestRate'] as num).toDouble() 
          : null,
      goalType: map['goalType'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id,
        nameEn,
        nameBn,
        targetAmount,
        currentAmount,
        maturityDate,
        interestRate,
        goalType,
        createdAt,
        updatedAt,
      ];

  /// Calculate progress percentage
  double get progressPercentage {
    if (targetAmount == 0) return 0;
    return (currentAmount / targetAmount) * 100;
  }

  /// Calculate monthly target needed to reach goal by maturity
  double? get monthlyTarget {
    if (maturityDate == null) return null;
    final now = DateTime.now();
    final monthsRemaining = maturityDate!.difference(now).inDays ~/ 30;
    if (monthsRemaining <= 0) return null;
    final remaining = targetAmount - currentAmount;
    return remaining / monthsRemaining;
  }

  /// Calculate projected maturity value with simple interest
  double? get projectedMaturityValue {
    if (interestRate == null || maturityDate == null) return null;
    final years = maturityDate!.difference(DateTime.now()).inDays / 365;
    if (years <= 0) return currentAmount;
    final interest = currentAmount * interestRate! * years / 100;
    return currentAmount + interest;
  }
}

/// Zakat Record entity for tracking zakat payments
class ZakatRecordEntity extends Equatable {
  final String id;
  final double totalAssets;
  final double zakatAmount;
  final DateTime paymentDate;
  final String note;
  final DateTime createdAt;

  const ZakatRecordEntity({
    required this.id,
    required this.totalAssets,
    required this.zakatAmount,
    required this.paymentDate,
    this.note = '',
    required this.createdAt,
  });

  ZakatRecordEntity copyWith({
    String? id,
    double? totalAssets,
    double? zakatAmount,
    DateTime? paymentDate,
    String? note,
    DateTime? createdAt,
  }) {
    return ZakatRecordEntity(
      id: id ?? this.id,
      totalAssets: totalAssets ?? this.totalAssets,
      zakatAmount: zakatAmount ?? this.zakatAmount,
      paymentDate: paymentDate ?? this.paymentDate,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'totalAssets': totalAssets,
      'zakatAmount': zakatAmount,
      'paymentDate': paymentDate.toIso8601String(),
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ZakatRecordEntity.fromMap(Map<String, dynamic> map) {
    return ZakatRecordEntity(
      id: map['id'] as String,
      totalAssets: (map['totalAssets'] as num).toDouble(),
      zakatAmount: (map['zakatAmount'] as num).toDouble(),
      paymentDate: DateTime.parse(map['paymentDate'] as String),
      note: map['note'] as String? ?? '',
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id,
        totalAssets,
        zakatAmount,
        paymentDate,
        note,
        createdAt,
      ];
}

/// Family Member entity for multi-user mode
class FamilyMemberEntity extends Equatable {
  final String id;
  final String name;
  final bool isAdmin;
  final String? pinHash; // Simple PIN hash (not cryptographic for MVP)
  final bool isActive;
  final DateTime createdAt;

  const FamilyMemberEntity({
    required this.id,
    required this.name,
    this.isAdmin = false,
    this.pinHash,
    this.isActive = true,
    required this.createdAt,
  });

  FamilyMemberEntity copyWith({
    String? id,
    String? name,
    bool? isAdmin,
    String? pinHash,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return FamilyMemberEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      isAdmin: isAdmin ?? this.isAdmin,
      pinHash: pinHash ?? this.pinHash,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'isAdmin': isAdmin,
      'pinHash': pinHash,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory FamilyMemberEntity.fromMap(Map<String, dynamic> map) {
    return FamilyMemberEntity(
      id: map['id'] as String,
      name: map['name'] as String,
      isAdmin: map['isAdmin'] as bool? ?? false,
      pinHash: map['pinHash'] as String?,
      isActive: map['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        isAdmin,
        pinHash,
        isActive,
        createdAt,
      ];
}
