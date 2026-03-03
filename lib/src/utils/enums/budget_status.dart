enum BudgetStatus {
  active,
  completed,
  expired,
  cancelled;

  String get displayName {
    switch (this) {
      case BudgetStatus.active:
        return 'Active';
      case BudgetStatus.completed:
        return 'Completed';
      case BudgetStatus.expired:
        return 'Expired';
      case BudgetStatus.cancelled:
        return 'Cancelled';
    }
  }

  String get apiValue {
    switch (this) {
      case BudgetStatus.active:
        return 'ACTIVE';
      case BudgetStatus.completed:
        return 'COMPLETED';
      case BudgetStatus.expired:
        return 'EXPIRED';
      case BudgetStatus.cancelled:
        return 'CANCELLED';
    }
  }

  String get iconAsset {
    switch (this) {
      case BudgetStatus.active:
        return 'assets/icons/status/active.svg';
      case BudgetStatus.completed:
        return 'assets/icons/status/completed.svg';
      case BudgetStatus.expired:
        return 'assets/icons/status/expired.svg';
      case BudgetStatus.cancelled:
        return 'assets/icons/status/cancelled.svg';
    }
  }

  String get colorVariant {
    switch (this) {
      case BudgetStatus.active:
        return 'primary';
      case BudgetStatus.completed:
        return 'success';
      case BudgetStatus.expired:
        return 'warning';
      case BudgetStatus.cancelled:
        return 'error';
    }
  }

  bool get isActive => this == BudgetStatus.active;
  bool get isCompleted => this == BudgetStatus.completed;
  bool get isExpired => this == BudgetStatus.expired;
  bool get isCancelled => this == BudgetStatus.cancelled;

  static BudgetStatus fromApiValue(String value) {
    switch (value.toUpperCase()) {
      case 'ACTIVE':
        return BudgetStatus.active;
      case 'COMPLETED':
        return BudgetStatus.completed;
      case 'EXPIRED':
        return BudgetStatus.expired;
      case 'CANCELLED':
        return BudgetStatus.cancelled;
      default:
        return BudgetStatus.active;
    }
  }

  static BudgetStatus fromDisplayName(String displayName) {
    switch (displayName.toLowerCase()) {
      case 'active':
        return BudgetStatus.active;
      case 'completed':
        return BudgetStatus.completed;
      case 'expired':
        return BudgetStatus.expired;
      case 'cancelled':
        return BudgetStatus.cancelled;
      default:
        return BudgetStatus.active;
    }
  }

  static BudgetStatus calculateStatus({
    required bool isActive,
    required DateTime endDate,
    required double spentAmount,
    required double budgetAmount,
  }) {
    if (!isActive) {
      return BudgetStatus.cancelled;
    }

    final now = DateTime.now();
    if (now.isAfter(endDate)) {
      return BudgetStatus.expired;
    }

    if (spentAmount >= budgetAmount) {
      return BudgetStatus.completed;
    }

    return BudgetStatus.active;
  }

  static List<BudgetStatus> get activeStatuses => [BudgetStatus.active];

  static List<BudgetStatus> get inactiveStatuses => [
    BudgetStatus.completed,
    BudgetStatus.expired,
    BudgetStatus.cancelled,
  ];

  static List<BudgetStatus> get valuesForSelection => [
    BudgetStatus.active,
    BudgetStatus.completed,
    BudgetStatus.expired,
    BudgetStatus.cancelled,
  ];

  String get description {
    switch (this) {
      case BudgetStatus.active:
        return 'Budget is currently active and tracking expenses';
      case BudgetStatus.completed:
        return 'Budget spending limit has been reached';
      case BudgetStatus.expired:
        return 'Budget period has ended';
      case BudgetStatus.cancelled:
        return 'Budget was manually cancelled';
    }
  }

  bool get canEdit {
    switch (this) {
      case BudgetStatus.active:
        return true;
      case BudgetStatus.completed:
      case BudgetStatus.expired:
      case BudgetStatus.cancelled:
        return false;
    }
  }

  bool get canDelete {
    return true; // All statuses can be deleted
  }

  bool get canRenew {
    return this == BudgetStatus.expired || this == BudgetStatus.completed;
  }

  bool get canCancel {
    return this == BudgetStatus.active;
  }

  bool get canReactivate {
    return this == BudgetStatus.cancelled;
  }

  String get actionButtonText {
    switch (this) {
      case BudgetStatus.active:
        return 'Cancel Budget';
      case BudgetStatus.completed:
        return 'Renew Budget';
      case BudgetStatus.expired:
        return 'Renew Budget';
      case BudgetStatus.cancelled:
        return 'Reactivate';
    }
  }

  static Map<BudgetStatus, String> get displayMap => {
    BudgetStatus.active: 'Active',
    BudgetStatus.completed: 'Completed',
    BudgetStatus.expired: 'Expired',
    BudgetStatus.cancelled: 'Cancelled',
  };

  static List<String> get displayNames =>
      values.map((type) => type.displayName).toList();

  String get progressDescription {
    switch (this) {
      case BudgetStatus.active:
        return 'Tracking expenses';
      case BudgetStatus.completed:
        return 'Budget limit reached';
      case BudgetStatus.expired:
        return 'Time period ended';
      case BudgetStatus.cancelled:
        return 'Budget cancelled';
    }
  }

  bool get showsProgress {
    switch (this) {
      case BudgetStatus.active:
      case BudgetStatus.completed:
        return true;
      case BudgetStatus.expired:
      case BudgetStatus.cancelled:
        return false;
    }
  }

  bool get canReceiveAlerts {
    return this == BudgetStatus.active;
  }

  String get statusBadgeVariant {
    switch (this) {
      case BudgetStatus.active:
        return 'primary';
      case BudgetStatus.completed:
        return 'success';
      case BudgetStatus.expired:
        return 'warning';
      case BudgetStatus.cancelled:
        return 'error';
    }
  }
}