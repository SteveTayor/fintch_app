import "barchart_data.dart";
import "category_model.dart";

class AnalysisData {
  final double totalAmount;
  final List<BarChartData> monthlyData;
  final List<CategoryData> categoryBreakdown;

  AnalysisData({
    required this.totalAmount,
    required this.monthlyData,
    required this.categoryBreakdown,
  });
}
