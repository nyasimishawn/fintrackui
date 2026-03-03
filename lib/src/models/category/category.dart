import 'package:fintrack/src/utils/enums/transaction_type.dart';

class Category {
  final int? id;
  final String name;
  final String description;
  final TransactionType transactionType;
  final bool isSystem;
  final DateTime? createdAt;
  final int? userId;

  Category({
    this.id,
    required this.name,
    required this.description,
    required this.transactionType,
    this.isSystem = false,
    this.createdAt,
    this.userId,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      transactionType: TransactionType.values.firstWhere(
            (e) => e.name == json['transactionType'],
        orElse: () => TransactionType.expense,
      ),
      isSystem: json['isSystem'] ?? false,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      userId: json['userId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'transactionType': transactionType.name,
      'isSystem': isSystem,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (userId != null) 'userId': userId,
    };
  }

  Category copyWith({
    int? id,
    String? name,
    String? description,
    TransactionType? transactionType,
    bool? isSystem,
    DateTime? createdAt,
    int? userId,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      transactionType: transactionType ?? this.transactionType,
      isSystem: isSystem ?? this.isSystem,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
    );
  }

  @override
  String toString() {
    return 'Category(id: $id, name: $name, type: $transactionType, isSystem: $isSystem)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Category &&
        other.id == id &&
        other.name == name &&
        other.transactionType == transactionType;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    transactionType.hashCode;
  }
}


