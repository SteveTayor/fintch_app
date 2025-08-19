import "../../../../services/api/models/transfer/get_alltransactions_response.dart";

// class MonthlyTransactionSummary {
//   final DateTime month;
//   final String monthYear; // e.g., "JUNE 2025"
//   final double totalIn;
//   final double totalOut;
//   final List<AllTransaction> transactions;

//   MonthlyTransactionSummary({
//     required this.month,
//     required this.monthYear,
//     required this.totalIn,
//     required this.totalOut,
//     required this.transactions,
//   });
// }

class MonthlyTransactionSummary {
  final DateTime month;
  final String monthYear;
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

  // Helper method to get net amount (In - Out)
  double get netAmount => totalIn - totalOut;

  // Helper method to check if it's a profitable month
  bool get isProfitable => totalIn > totalOut;

  @override
  String toString() {
    return 'MonthlyTransactionSummary(month: $monthYear, totalIn: $totalIn, totalOut: $totalOut, transactions: ${transactions.length})';
  }
}
