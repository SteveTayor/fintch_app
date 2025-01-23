import "package:intl/intl.dart";

extension StringExtension on String {
  String get capitalizeFirstLetter {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String get formatMoney {
    final amount = double.tryParse(this) ?? 0.0;
    final formatter = NumberFormat("#,##0.00");
    return formatter.format(amount);
  }
}
