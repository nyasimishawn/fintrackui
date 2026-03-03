class Budget {
  final int? id;
  final String name;
  final String? description;
  final double amount;
  final DateTime startDate;
  final DateTime endDate;
  final double spentAmount;
  final bool isActive;
  final int alertThreshold;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;
  final int? categoryId;

  Budget({
    this.id,
    required this.name,
    this.description,
    required this.amount,
    required this.startDate,
    required this.endDate,
    this.spentAmount = 0.0,
    this.isActive = true,
    this.alertThreshold = 80,
    this.createdAt,
    this.updatedAt,
    this.userId,
    this.categoryId,
  });

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'],
      amount: (json['amount'] ?? 0.0).toDouble(),
      startDate: DateTime.parse(json['startDate'] ?? DateTime.now().toIso8601String()),
      endDate: DateTime.parse(json['endDate'] ?? DateTime.now().toIso8601String()),
      spentAmount: (json['spentAmount'] ?? 0.0).toDouble(),
      isActive: json['isActive'] ?? true,
      alertThreshold: json['alertThreshold'] ?? 80,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      userId: json['userId'],
      categoryId: json['categoryId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'amount': amount,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'spentAmount': spentAmount,
      'isActive': isActive,
      'alertThreshold': alertThreshold,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (userId != null) 'userId': userId,
      if (categoryId != null) 'categoryId': categoryId,
    };
  }

  double get remainingAmount => amount - spentAmount;
  double get progressPercentage => amount > 0 ? (spentAmount / amount) * 100 : 0.0;
  bool get isOverBudget => spentAmount > amount;
  bool get isNearLimit => progressPercentage >= alertThreshold && !isOverBudget;
  int get daysRemaining => endDate.difference(DateTime.now()).inDays;
  bool get isExpired => endDate.isBefore(DateTime.now());

  Budget copyWith({
    int? id,
    String? name,
    String? description,
    double? amount,
    DateTime? startDate,
    DateTime? endDate,
    double? spentAmount,
    bool? isActive,
    int? alertThreshold,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? userId,
    int? categoryId,
  }) {
    return Budget(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      spentAmount: spentAmount ?? this.spentAmount,
      isActive: isActive ?? this.isActive,
      alertThreshold: alertThreshold ?? this.alertThreshold,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      categoryId: categoryId ?? this.categoryId,
    );
  }

  @override
  String toString() {
    return 'Budget(id: $id, name: $name, amount: $amount, spent: $spentAmount, progress: $progressPercentage%)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Budget &&
        other.id == id &&
        other.name == name &&
        other.amount == amount &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    amount.hashCode ^
    startDate.hashCode ^
    endDate.hashCode ^
    categoryId.hashCode;
  }
}