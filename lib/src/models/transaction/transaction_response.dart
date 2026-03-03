import 'package:fintrack/src/utils/enums/transaction_type.dart';


class TransactionResponse {
  final int id;
  final String description;
  final double amount;
  final TransactionType type;
  final DateTime transactionDate;
  final String? notes;
  final String? attachmentUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int accountId;
  final String accountName;
  final int? categoryId;
  final String? categoryName;
  final int? toAccountId;
  final String? toAccountName;
  final int userId;

  TransactionResponse({
    required this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.transactionDate,
    this.notes,
    this.attachmentUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.accountId,
    required this.accountName,
    this.categoryId,
    this.categoryName,
    this.toAccountId,
    this.toAccountName,
    required this.userId,
  });

  factory TransactionResponse.fromJson(Map<String, dynamic> json) {
    return TransactionResponse(
      id: json['id'] ?? 0,
      description: json['description'] ?? '',
      amount: (json['amount'] ?? 0.0).toDouble(),
      type: TransactionType.values.firstWhere(
            (e) => e.name == json['type'],
        orElse: () => TransactionType.expense,
      ),
      transactionDate: DateTime.parse(json['transactionDate'] ?? DateTime.now().toIso8601String()),
      notes: json['notes'],
      attachmentUrl: json['attachmentUrl'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      accountId: json['accountId'] ?? 0,
      accountName: json['accountName'] ?? '',
      categoryId: json['categoryId'],
      categoryName: json['categoryName'],
      toAccountId: json['toAccountId'],
      toAccountName: json['toAccountName'],
      userId: json['userId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'amount': amount,
      'type': type.name,
      'transactionDate': transactionDate.toIso8601String(),
      if (notes != null) 'notes': notes,
      if (attachmentUrl != null) 'attachmentUrl': attachmentUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'accountId': accountId,
      'accountName': accountName,
      if (categoryId != null) 'categoryId': categoryId,
      if (categoryName != null) 'categoryName': categoryName,
      if (toAccountId != null) 'toAccountId': toAccountId,
      if (toAccountName != null) 'toAccountName': toAccountName,
      'userId': userId,
    };
  }

  TransactionResponse copyWith({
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
    String? accountName,
    int? categoryId,
    String? categoryName,
    int? toAccountId,
    String? toAccountName,
    int? userId,
  }) {
    return TransactionResponse(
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
      accountName: accountName ?? this.accountName,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      toAccountId: toAccountId ?? this.toAccountId,
      toAccountName: toAccountName ?? this.toAccountName,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() {
    return 'TransactionResponse(id: $id, description: $description, amount: $amount, type: $type, account: $accountName)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is TransactionResponse &&
        other.id == id &&
        other.description == description &&
        other.amount == amount &&
        other.type == type &&
        other.transactionDate == transactionDate &&
        other.accountId == accountId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    description.hashCode ^
    amount.hashCode ^
    type.hashCode ^
    transactionDate.hashCode ^
    accountId.hashCode;
  }
}

