class Goal {
  final int? id;
  final String name;
  final String? description;
  final double targetAmount;
  final double currentAmount;
  final DateTime? targetDate;
  final GoalStatus status;
  final bool isCompleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? userId;
  final int? savingsAccountId;

  Goal({
    this.id,
    required this.name,
    this.description,
    required this.targetAmount,
    this.currentAmount = 0.0,
    this.targetDate,
    this.status = GoalStatus.IN_PROGRESS,
    this.isCompleted = false,
    this.createdAt,
    this.updatedAt,
    this.userId,
    this.savingsAccountId,
  });

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'],
      name: json['name'] ?? '',
      description: json['description'],
      targetAmount: (json['targetAmount'] ?? 0.0).toDouble(),
      currentAmount: (json['currentAmount'] ?? 0.0).toDouble(),
      targetDate: json['targetDate'] != null ? DateTime.parse(json['targetDate']) : null,
      status: GoalStatus.values.firstWhere(
            (e) => e.name == json['status'],
        orElse: () => GoalStatus.IN_PROGRESS,
      ),
      isCompleted: json['isCompleted'] ?? false,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
      userId: json['userId'],
      savingsAccountId: json['savingsAccountId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      if (targetDate != null) 'targetDate': targetDate!.toIso8601String(),
      'status': status.name,
      'isCompleted': isCompleted,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
      if (userId != null) 'userId': userId,
      if (savingsAccountId != null) 'savingsAccountId': savingsAccountId,
    };
  }

  double get progressPercentage => targetAmount > 0 ? (currentAmount / targetAmount) * 100 : 0.0;
  double get remainingAmount => targetAmount - currentAmount;
  int get daysRemaining => targetDate != null ? targetDate!.difference(DateTime.now()).inDays : 0;
  bool get isOverdue => targetDate != null && targetDate!.isBefore(DateTime.now()) && !isCompleted;
  bool get isAchieved => currentAmount >= targetAmount;

  Goal copyWith({
    int? id,
    String? name,
    String? description,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
    GoalStatus? status,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? userId,
    int? savingsAccountId,
  }) {
    return Goal(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
      status: status ?? this.status,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      savingsAccountId: savingsAccountId ?? this.savingsAccountId,
    );
  }

  @override
  String toString() {
    return 'Goal(id: $id, name: $name, progress: $progressPercentage%, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Goal &&
        other.id == id &&
        other.name == name &&
        other.targetAmount == targetAmount &&
        other.targetDate == targetDate;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    name.hashCode ^
    targetAmount.hashCode ^
    targetDate.hashCode;
  }
}

enum GoalStatus {
  IN_PROGRESS,
  COMPLETED,
  CANCELLED,
}

extension GoalStatusExtension on GoalStatus {
  String get displayName {
    switch (this) {
      case GoalStatus.IN_PROGRESS:
        return 'In Progress';
      case GoalStatus.COMPLETED:
        return 'Completed';
      case GoalStatus.CANCELLED:
        return 'Cancelled';
    }
  }
}