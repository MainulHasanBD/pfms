import 'package:equatable/equatable.dart';
import '../core/constants/app_constants.dart';

/// Transaction entity representing an income or expense record.
/// 
/// This is the core domain model for all financial transactions.
/// Optimized for offline-first storage with Hive/Isar compatibility.
class TransactionEntity extends Equatable {
  final String id;
  final double amount;
  final TransactionType type;
  final String categoryId;
  final String categoryNameEn;
  final String categoryNameBn;
  final DateTime date;
  final String note;
  final PaymentMethod paymentMethod;
  final String? familyMemberId;
  final String? familyMemberName;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  // Remittance-specific fields (optional, for Phase 2)
  final String? remittanceCountry;
  final double? exchangeRate;
  final String? remittancePurpose; // family_support, savings, debt, investment
  
  const TransactionEntity({
    required this.id,
    required this.amount,
    required this.type,
    required this.categoryId,
    required this.categoryNameEn,
    required this.categoryNameBn,
    required this.date,
    this.note = '',
    required this.paymentMethod,
    this.familyMemberId,
    this.familyMemberName,
    required this.createdAt,
    required this.updatedAt,
    this.remittanceCountry,
    this.exchangeRate,
    this.remittancePurpose,
  });
  
  /// Create a copy with updated fields
  TransactionEntity copyWith({
    String? id,
    double? amount,
    TransactionType? type,
    String? categoryId,
    String? categoryNameEn,
    String? categoryNameBn,
    DateTime? date,
    String? note,
    PaymentMethod? paymentMethod,
    String? familyMemberId,
    String? familyMemberName,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? remittanceCountry,
    double? exchangeRate,
    String? remittancePurpose,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      categoryNameEn: categoryNameEn ?? this.categoryNameEn,
      categoryNameBn: categoryNameBn ?? this.categoryNameBn,
      date: date ?? this.date,
      note: note ?? this.note,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      familyMemberId: familyMemberId ?? this.familyMemberId,
      familyMemberName: familyMemberName ?? this.familyMemberName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      remittanceCountry: remittanceCountry ?? this.remittanceCountry,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      remittancePurpose: remittancePurpose ?? this.remittancePurpose,
    );
  }
  
  /// Convert to map for database storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'type': type.index,
      'categoryId': categoryId,
      'categoryNameEn': categoryNameEn,
      'categoryNameBn': categoryNameBn,
      'date': date.toIso8601String(),
      'note': note,
      'paymentMethod': paymentMethod.index,
      'familyMemberId': familyMemberId,
      'familyMemberName': familyMemberName,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'remittanceCountry': remittanceCountry,
      'exchangeRate': exchangeRate,
      'remittancePurpose': remittancePurpose,
    };
  }
  
  /// Create from database map
  factory TransactionEntity.fromMap(Map<String, dynamic> map) {
    return TransactionEntity(
      id: map['id'] as String,
      amount: (map['amount'] as num).toDouble(),
      type: TransactionType.values[map['type'] as int],
      categoryId: map['categoryId'] as String,
      categoryNameEn: map['categoryNameEn'] as String,
      categoryNameBn: map['categoryNameBn'] as String,
      date: DateTime.parse(map['date'] as String),
      note: map['note'] as String? ?? '',
      paymentMethod: PaymentMethod.values[map['paymentMethod'] as int],
      familyMemberId: map['familyMemberId'] as String?,
      familyMemberName: map['familyMemberName'] as String?,
      createdAt: DateTime.parse(map['createdAt'] as String),
      updatedAt: DateTime.parse(map['updatedAt'] as String),
      remittanceCountry: map['remittanceCountry'] as String?,
      exchangeRate: map['exchangeRate'] as double?,
      remittancePurpose: map['remittancePurpose'] as String?,
    );
  }
  
  @override
  List<Object?> get props => [
        id,
        amount,
        type,
        categoryId,
        categoryNameEn,
        categoryNameBn,
        date,
        note,
        paymentMethod,
        familyMemberId,
        familyMemberName,
        createdAt,
        updatedAt,
        remittanceCountry,
        exchangeRate,
        remittancePurpose,
      ];
  
  /// Check if transaction is income
  bool get isIncome => type == TransactionType.income;
  
  /// Check if transaction is expense
  bool get isExpense => type == TransactionType.expense;
}
