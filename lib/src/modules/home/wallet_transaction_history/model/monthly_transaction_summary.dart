import "../../../../services/api/models/transfer/get_alltransactions_response.dart";

class MonthlyTransactionSummary {
  final DateTime month;
  final String monthYear; // e.g., "JUNE 2025"
  final double totalIn;
  final double totalOut;
  final List<AllTransaction> transactions;

  MonthlyTransactionSummary({
    required this.month,
    required this.monthYear,
    required this.totalIn,
    required this.totalOut,
    required this.transactions,
  });
}
