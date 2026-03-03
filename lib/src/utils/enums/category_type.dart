enum CategoryType {
  income,
  expense,
  transfer,
}

extension CategoryTypeExtension on CategoryType {
  /// Returns a user-friendly display name.
  String get label {
    switch (this) {
      case CategoryType.income:
        return "Income";
      case CategoryType.expense:
        return "Expense";
      case CategoryType.transfer:
        return "Transfer";
    }
  }

  /// Convert enum to string value (for API serialization).
  String toJson() {
    switch (this) {
      case CategoryType.income:
        return "INCOME";
      case CategoryType.expense:
        return "EXPENSE";
      case CategoryType.transfer:
        return "TRANSFER";
    }
  }

  /// Parse string value (from API) into [CategoryType].
  static CategoryType fromJson(String value) {
    switch (value.toUpperCase()) {
      case "INCOME":
        return CategoryType.income;
      case "EXPENSE":
        return CategoryType.expense;
      case "TRANSFER":
        return CategoryType.transfer;
      default:
        throw ArgumentError("Invalid CategoryType: $value");
    }
  }
}