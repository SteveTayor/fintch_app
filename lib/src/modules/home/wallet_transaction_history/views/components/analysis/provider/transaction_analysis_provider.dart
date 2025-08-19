import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../model/analysis_data.dart";
import "../model/analysis_state.dart";
import "../model/barchart_data.dart";
import "../model/category_model.dart";

// Provider
final transactionAnalysisProvider = StateNotifierProvider<
    TransactionAnalysisNotifier, TransactionAnalysisState>((ref) {
  return TransactionAnalysisNotifier();
});

// Notifier
class TransactionAnalysisNotifier
    extends StateNotifier<TransactionAnalysisState> {
  TransactionAnalysisNotifier()
      : super(TransactionAnalysisState(
          startDate: DateTime.now().subtract(const Duration(days: 30)),
          endDate: DateTime.now(),
        ));

  void setAnalysisType(String type) {
    state = state.copyWith(analysisType: type);
    loadAnalysisData();
  }

  void setTimePeriod(String period, DateTime? start, DateTime? end) {
    DateTime newStart;
    DateTime newEnd = DateTime.now();

    switch (period) {
      case "month":
        newStart = DateTime(newEnd.year, newEnd.month, 1);
        break;
      case "quarter":
        final currentQuarter = ((newEnd.month - 1) ~/ 3) + 1;
        final quarterStartMonth = (currentQuarter - 1) * 3 + 1;
        newStart = DateTime(newEnd.year, quarterStartMonth, 1);
        break;
      case "year":
        newStart = DateTime(newEnd.year, 1, 1);
        break;
      case "custom":
        newStart = start ?? state.startDate;
        newEnd = end ?? state.endDate;
        break;
      default:
        newStart = DateTime(newEnd.year, newEnd.month, 1);
    }

    state = state.copyWith(
      timePeriod: period,
      startDate: newStart,
      endDate: newEnd,
    );
    loadAnalysisData();
  }

  Future<void> loadAnalysisData() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock data - replace with actual API call
      final analysisData = _generateMockData();

      state = state.copyWith(
        isLoading: false,
        analysisData: analysisData,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  AnalysisData _generateMockData() {
    // Generate mock bar chart data
    final barData = <BarChartData>[];
    final random = DateTime.now().millisecondsSinceEpoch;

    for (int i = 0; i < 12; i++) {
      final amount = (50000 + (random + i * 1000) % 100000).toDouble();
      barData.add(BarChartData(x: i, y: amount));
    }

    // Generate mock category data
    final categoryData = [
      CategoryData(
        name: "Food & Dining",
        amount: 45000,
        color: Colors.orange,
        percentage: 35.0,
      ),
      CategoryData(
        name: "Transportation",
        amount: 25000,
        color: Colors.blue,
        percentage: 20.0,
      ),
      CategoryData(
        name: "Shopping",
        amount: 20000,
        color: Colors.green,
        percentage: 15.0,
      ),
      CategoryData(
        name: "Bills & Utilities",
        amount: 15000,
        color: Colors.red,
        percentage: 12.0,
      ),
      CategoryData(
        name: "Entertainment",
        amount: 12000,
        color: Colors.purple,
        percentage: 10.0,
      ),
      CategoryData(
        name: "Others",
        amount: 8000,
        color: Colors.grey,
        percentage: 8.0,
      ),
    ];

    final totalAmount = categoryData.fold(0.0, (sum, cat) => sum + cat.amount);

    return AnalysisData(
      totalAmount: totalAmount,
      monthlyData: barData,
      categoryBreakdown: categoryData,
    );
  }

  void showTimePeriodSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => TimePeriodSelector(
        currentPeriod: state.timePeriod,
        onPeriodSelected: (period, start, end) {
          setTimePeriod(period, start, end);
          Navigator.pop(context);
        },
      ),
    );
  }

  void onSupportPressed() {
    // Implement support functionality
    print("Support pressed");
  }
}

// Time Period Selector Widget
class TimePeriodSelector extends StatefulWidget {
  final String currentPeriod;
  final Function(String period, DateTime? start, DateTime? end)
      onPeriodSelected;

  const TimePeriodSelector({
    super.key,
    required this.currentPeriod,
    required this.onPeriodSelected,
  });

  @override
  State<TimePeriodSelector> createState() => _TimePeriodSelectorState();
}

class _TimePeriodSelectorState extends State<TimePeriodSelector> {
  String selectedPeriod = "month";
  DateTime? customStartDate;
  DateTime? customEndDate;

  @override
  void initState() {
    super.initState();
    selectedPeriod = widget.currentPeriod;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Select Time Period',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 20),

//           // Period options
//           _buildPeriodOption('month', 'This Month'),
//           _buildPeriodOption('quarter', 'This Quarter'),
//           _buildPeriodOption('year', 'This Year'),
//           _buildPeriodOption('custom', 'Custom Range'),

//           // Custom date selectors
//           if (selectedPeriod == 'custom') ...[
//             const SizedBox(height: 16),
//             Row(
//               children: [
//                 Expanded(
//                   child: _buildDateSelector(
//                     'Start Date',
//                     customStartDate,
//                     (date) => setState(() => customStartDate = date),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: _buildDateSelector(
//                     'End Date',
//                     customEndDate,
//                     (date) => setState(() => customEndDate = date),
//                   ),
//                 ),
//               ],
//             ),
//           ],

//           const SizedBox(height: 24),

//           // Apply button
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: _canApply ? _applySelection : null,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: const Text(
//                 'Apply',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPeriodOption(String value, String label) {
//     return RadioListTile<String>(
//       value: value,
//       groupValue: selectedPeriod,
//       onChanged: (value) => setState(() => selectedPeriod = value!),
//       title: Text(label),
//       contentPadding: EdgeInsets.zero,
//     );
//   }

//   Widget _buildDateSelector(String label, DateTime? date, Function(DateTime) onSelect) {
//     return GestureDetector(
//       onTap: () async {
//         final selected = await showDatePicker(
//           context: context,
//           initialDate: date ?? DateTime.now(),
//           firstDate: DateTime(2020),
//           lastDate: DateTime.now(),
//         );
//         if (selected != null) {
//           onSelect(selected);
//         }
//       },
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.grey[300]!),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 12,
//                 color: Colors.grey,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               date != null
//                   ? '${date.day}/${date.month}/${date.year}'
//                   : 'Select date',
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   bool get
        );
  }
}
