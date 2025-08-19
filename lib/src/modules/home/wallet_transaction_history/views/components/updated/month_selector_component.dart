import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../configs/theme/app_colors.dart";
import "../../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "analysis_filter_dialog.dart";
import "updated_provider.dart";

class MonthSelectorSection extends ConsumerWidget {
  const MonthSelectorSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(updatedTransactionHistoryNotifier);
    final currentSummary = provider.currentMonthSummary;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Month selector with dropdown and Analysis button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Month selector
              GestureDetector(
                onTap: provider.toggleMonthSelector,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        provider.selectedMonthFormatted,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        provider.isMonthSelectorOpen
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey.shade600,
                      ),
                    ],
                  ),
                ),
              ),

              // Analysis button
              AppElevatedButton(
                text: "Analysis",
                onPressed: () => _showAnalysisDialog(context, ref),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                fixedSize: const Size(100, 36),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          // Month dropdown list
          if (provider.isMonthSelectorOpen) ...[
            const SizedBox(height: 12),
            Container(
              constraints: const BoxConstraints(maxHeight: 200),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: provider.monthlySummaries.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  color: Colors.grey.shade200,
                ),
                itemBuilder: (context, index) {
                  final summary = provider.monthlySummaries[index];
                  final isSelected =
                      summary.month.year == provider.selectedMonth.year &&
                          summary.month.month == provider.selectedMonth.month;

                  return ListTile(
                    dense: true,
                    selected: isSelected,
                    selectedTileColor: AppColors.primary.withOpacity(0.1),
                    title: Text(
                      summary.monthYear,
                      style: TextStyle(
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected ? AppColors.primary : Colors.black87,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check, color: AppColors.primary, size: 20)
                        : null,
                    onTap: () => provider.selectMonth(summary.month),
                  );
                },
              ),
            ),
          ],

          // In/Out summary
          if (currentSummary != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                // Money In
                Expanded(
                  child: _SummaryCard(
                    label: "In",
                    amount: "₦${_formatAmount(currentSummary.totalIn)}",
                    isPositive: true,
                  ),
                ),
                const SizedBox(width: 12),
                // Money Out
                Expanded(
                  child: _SummaryCard(
                    label: "Out",
                    amount: "₦${_formatAmount(currentSummary.totalOut)}",
                    isPositive: false,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  void _showAnalysisDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => const AnalysisFilterDialog(),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 1000000) {
      return "${(amount / 1000000).toStringAsFixed(1)}M";
    } else if (amount >= 1000) {
      return "${(amount / 1000).toStringAsFixed(1)}K";
    } else {
      return amount.toStringAsFixed(2);
    }
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String amount;
  final bool isPositive;

  const _SummaryCard({
    required this.label,
    required this.amount,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isPositive ? Colors.green.shade50 : Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isPositive ? Colors.green.shade200 : Colors.red.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isPositive ? Colors.green.shade700 : Colors.red.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
