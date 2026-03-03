class GoalRequest {
  final String name;
  final String? description;
  final double targetAmount;
  final int? savingsAccountId;
  final DateTime? targetDate;

  GoalRequest({
    required this.name,
    this.description,
    required this.targetAmount,
    this.savingsAccountId,
    this.targetDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      if (description != null) 'description': description,
      'targetAmount': targetAmount,
      if (savingsAccountId != null) 'savingsAccountId': savingsAccountId,
      if (targetDate != null) 'targetDate': targetDate!.toIso8601String(),
    };
  }

  GoalRequest copyWith({
    String? name,
    String? description,
    double? targetAmount,
    int? savingsAccountId,
    DateTime? targetDate,
  }) {
    return GoalRequest(
      name: name ?? this.name,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      savingsAccountId: savingsAccountId ?? this.savingsAccountId,
      targetDate: targetDate ?? this.targetDate,
    );
  }

  @override
  String toString() {
    return 'GoalRequest(name: $name, targetAmount: $targetAmount, targetDate: $targetDate)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GoalRequest &&
        other.name == name &&
        other.targetAmount == targetAmount &&
        other.targetDate == targetDate;
  }

  @override
  int get hashCode {
    return name.hashCode ^
    targetAmount.hashCode ^
    targetDate.hashCode;
  }
}