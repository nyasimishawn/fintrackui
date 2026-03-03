import 'package:fintrack/src/utils/enums/transaction_type.dart';


class Transaction {
  final int? id;
  final String description;
  final double amount;
  final TransactionType type;
  final DateTime transactionDate;
  final String? notes;
  final String? attachmentUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? accountId;
  final int? categoryId;
  final int? toAccountId;
  final int? userId;

  Transaction({
    this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.transactionDate,
    this.notes,
    this.attachmentUrl,
    this.createdAt,
    this.updatedAt,
    this.accountId,
    this.categoryId,
    this.toAccountId,
    this.userId,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      description: json['description'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      type: TransactionType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => TransactionType.expense,
      ),
      transactionDate: DateTime.parse(json['transactionDate'] ?? DateTime.now().toIso8601String()),
      notes: json['notes'],
      attachmentUrl: json['attachmentUrl'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      accountId: json['accountId'],
      categoryId: json['categoryId'],
      toAccountId: json['toAccountId'],
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'description': description,
      'amount': amount,
      'type': type.name,
      'transactionDate': transactionDate.toIso8601String(),
      if (notes != null) 'notes': notes,
      if (attachmentUrl != null) 'attachmentUrl': attachmentUrl,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (accountId != null) 'accountId': accountId,
      if (categoryId != null) 'categoryId': categoryId,
      if (toAccountId != null) 'toAccountId': toAccountId,
      if (userId != null) 'userId': userId,
    };
  }

  Transaction copyWith({
    int? id,
    String? description,
    double? amount,
    TransactionType? type,
    DateTime? transactionDate,
    String? notes,
    String? attachmentUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? accountId,
    int? categoryId,
    int? toAccountId,
    int? userId,
  }) {
    return Transaction(
      id: id ?? this.id,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      transactionDate: transactionDate ?? this.transactionDate,
      notes: notes ?? this.notes,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      accountId: accountId ?? this.accountId,
      categoryId: categoryId ?? this.categoryId,
      toAccountId: toAccountId ?? this.toAccountId,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() {
    return 'Transaction(id: $id, description: $description, amount: $amount, type: $type, date: $transactionDate, accountId: $accountId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Transaction &&
        other.id == id &&
        other.description == description &&
        other.amount == amount &&
        other.type == type &&
        other.transactionDate == transactionDate &&
        other.accountId == accountId &&
        other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    description.hashCode ^
    amount.hashCode ^
    type.hashCode ^
    transactionDate.hashCode ^
    accountId.hashCode ^
    categoryId.hashCode;
  }
}



extension TransactionTypeExtension on TransactionType {
  String get displayName {
    switch (this) {
      case TransactionType.income:
        return 'Income';
      case TransactionType.expense:
        return 'Expense';
      case TransactionType.transfer:
        return 'Transfer';
    }
  }

  String get iconAsset {
    switch (this) {
      case TransactionType.income:
        return 'assets/icons/income.svg';
      case TransactionType.expense:
        return 'assets/icons/expense.svg';
      case TransactionType.transfer:
        return 'assets/icons/transfer.svg';
    }
  }
}