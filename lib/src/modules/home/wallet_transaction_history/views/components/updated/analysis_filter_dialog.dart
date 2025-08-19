import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../configs/theme/app_colors.dart";
import "../../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "updated_provider.dart";

class AnalysisFilterDialog extends ConsumerStatefulWidget {
  const AnalysisFilterDialog({super.key});

  @override
  ConsumerState<AnalysisFilterDialog> createState() =>
      _AnalysisFilterDialogState();
}

class _AnalysisFilterDialogState extends ConsumerState<AnalysisFilterDialog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // For Month tab
  int? selectedMonth;
  int? selectedYear;

  // For Time Frame tab
  DateTime? startDate;
  DateTime? endDate;

  final List<String> months = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Initialize with current date
    final now = DateTime.now();
    selectedMonth = now.month;
    selectedYear = now.year;
    startDate = DateTime(now.year, now.month, 1);
    endDate = now;
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Filter Analysis",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Tab Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey.shade600,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: "Month"),
                  Tab(text: "Time Frame"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tab Content
            SizedBox(
              height: 250,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildMonthTab(),
                  _buildTimeFrameTab(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Confirm Button
            SizedBox(
              width: double.infinity,
              child: AppElevatedButton(
                text: "Confirm",
                onPressed: _onConfirm,
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthTab() {
    return Column(
      children: [
        // Month and Year Selection
        Row(
          children: [
            // Month Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Month",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListView.builder(
                      itemCount: months.length,
                      itemBuilder: (context, index) {
                        final monthIndex = index + 1;
                        final isSelected = selectedMonth == monthIndex;

                        return ListTile(
                          dense: true,
                          selected: isSelected,
                          selectedTileColor: AppColors.primary.withOpacity(0.1),
                          title: Text(
                            (monthIndex).toString().padLeft(2, '0'),
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.black87,
                            ),
                          ),
                          onTap: () {
                            setState(() {
                              selectedMonth = monthIndex;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // Year Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Year",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 150,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListView.builder(
                      itemCount: 5, // Show last 5 years
                      itemBuilder: (context, index) {
                        final year = DateTime.now().year - index;
                        final isSelected = selectedYear == year;

                        return ListTile(
                          dense: true,
                          selected: isSelected,
                          selectedTileColor: AppColors.primary.withOpacity(0.1),
                          title: Text(
                            year.toString(),
                            style: TextStyle(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.black87,
                            ),
                          ),
                          onTap: () {
                            setState(() {
                              selectedYear = year;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeFrameTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Duration: Time range must not exceed 12 months",
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 16),

        // Start Date
        _buildDateSelector("Start Date", startDate, (date) {
          setState(() {
            startDate = date;
          });
        }),

        const SizedBox(height: 16),

        // End Date
        _buildDateSelector("End Date", endDate, (date) {
          setState(() {
            endDate = date;
          });
        }),
      ],
    );
  }

  Widget _buildDateSelector(
      String label, DateTime? selectedDate, Function(DateTime) onDateSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => _showDatePicker(selectedDate, onDateSelected),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.shade50,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate != null
                      ? "${selectedDate!.day.toString().padLeft(2, '0')}/${selectedDate!.month.toString().padLeft(2, '0')}/${selectedDate!.year}"
                      : "Select date",
                  style: TextStyle(
                    fontSize: 16,
                    color: selectedDate != null
                        ? Colors.black87
                        : Colors.grey.shade600,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.grey.shade600,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showDatePicker(
      DateTime? initialDate, Function(DateTime) onDateSelected) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      onDateSelected(date);
    }
  }

  void _onConfirm() {
    final provider = ref.read(updatedTransactionHistoryNotifier);

    if (_tabController.index == 0) {
      // Month tab selected
      if (selectedMonth != null && selectedYear != null) {
        provider.filterByMonth(selectedMonth!, selectedYear!);
      }
    } else {
      // Time frame tab selected
      if (startDate != null && endDate != null) {
        // Check if duration doesn't exceed 12 months
        final difference = endDate!.difference(startDate!).inDays;
        if (difference > 365) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Time range must not exceed 12 months"),
              backgroundColor: Colors.red,
            ),
          );
          return;
        }
        provider.filterByTimeFrame(startDate!, endDate!);
      }
    }

    Navigator.pop(context);
  }
}
