// State
import "package:fl_chart/fl_chart.dart" as pie;
import "package:flutter/material.dart";

import "analysis_data.dart";
import "barchart_data.dart";
import "category_model.dart";

class TransactionAnalysisState {
  final bool isLoading;
  final String analysisType; // 'expenses' or 'income'
  final DateTime startDate;
  final DateTime endDate;
  final String timePeriod; // 'month', 'quarter', 'year', 'custom'
  final AnalysisData? analysisData;
  final String? error;

  TransactionAnalysisState({
    this.isLoading = false,
    this.analysisType = "expenses",
    required this.startDate,
    required this.endDate,
    this.timePeriod = "month",
    this.analysisData,
    this.error,
  });

  TransactionAnalysisState copyWith({
    bool? isLoading,
    String? analysisType,
    DateTime? startDate,
    DateTime? endDate,
    String? timePeriod,
    AnalysisData? analysisData,
    String? error,
  }) {
    return TransactionAnalysisState(
      isLoading: isLoading ?? this.isLoading,
      analysisType: analysisType ?? this.analysisType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      timePeriod: timePeriod ?? this.timePeriod,
      analysisData: analysisData ?? this.analysisData,
      error: error ?? this.error,
    );
  }

  // Computed properties
  double get totalAmount => analysisData?.totalAmount ?? 0.0;

  List<BarChartData> get barGroups => analysisData?.monthlyData ?? [];

  double get maxBarValue {
    if (barGroups.isEmpty) return 100;
    final max = barGroups.map((e) => e.y).reduce((a, b) => a > b ? a : b);
    return (max * 1.2).ceilToDouble(); // Add 20% padding
  }

  List<CategoryData> get categoryData => analysisData?.categoryBreakdown ?? [];

  List<pie.PieChartSectionData> get pieChartSections {
    return categoryData.map((category) {
      return pie.PieChartSectionData(
        color: category.color,
        value: category.percentage,
        title: "${category.percentage.toStringAsFixed(1)}%",
        radius: 60,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  String get selectedPeriodText {
    switch (timePeriod) {
      case "month":
        return "${_getMonthName(startDate.month)} ${startDate.year}";
      case "quarter":
        final quarter = ((startDate.month - 1) ~/ 3) + 1;
        return "Q$quarter ${startDate.year}";
      case "year":
        return "${startDate.year}";
      case "custom":
        return "${startDate.day}/${startDate.month}/${startDate.year} - ${endDate.day}/${endDate.month}/${endDate.year}";
      default:
        return "${_getMonthName(startDate.month)} ${startDate.year}";
    }
  }

  String _getMonthName(int month) {
    const months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return months[month - 1];
  }

  String getBarChartLabel(int index) {
    if (timePeriod == "year") {
      return _getMonthName(index + 1);
    } else if (timePeriod == "quarter") {
      final month = startDate.month + index;
      return _getMonthName(month > 12 ? month - 12 : month);
    } else {
      // For month view, show weeks or days
      return "W${index + 1}";
    }
  }
}
