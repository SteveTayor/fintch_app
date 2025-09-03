import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../configs/theme/app_colors.dart";
import "../../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../../reuseable/utils/show_error.dart";
import "../../../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "updated_provider.dart";

class AnalysisFilterBottomSheet extends ConsumerStatefulWidget {
  final int initialTabIndex;
  const AnalysisFilterBottomSheet({super.key, this.initialTabIndex = 0});

  @override
  ConsumerState<AnalysisFilterBottomSheet> createState() =>
      _AnalysisFilterBottomSheetState();
}

class _AnalysisFilterBottomSheetState
    extends ConsumerState<AnalysisFilterBottomSheet>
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
    _tabController = TabController(
        length: 2, vsync: this, initialIndex: widget.initialTabIndex);

    // Initialize with current date
    // Initialize with the earliest available month/year from transactions
    final provider = ref.read(updatedTransactionHistoryNotifier);
    if (provider.allTransactionsInit.isNotEmpty) {
      final earliestTransaction = provider.allTransactionsInit
          .reduce((a, b) => a.createdAt.isBefore(b.createdAt) ? a : b)
          .createdAt;
      selectedMonth = earliestTransaction.month;
      selectedYear = earliestTransaction.year;
    } else {
      final now = DateTime.now();
      selectedMonth = now.month;
      selectedYear = now.year;
    }
    startDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
    endDate = DateTime.now();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(updatedTransactionHistoryNotifier);
    final availableMonths = _getAvailableMonths(provider.allTransactionsInit);
    final availableYears = _getAvailableYears(provider.allTransactionsInit);

    return InactivityWrapper(
      child: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.5,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              children: [
                // Drag handle
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Header with close button
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "",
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
                ),

                // Tab Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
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
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.grey.shade600,
                      dividerColor: Colors.transparent,
                      tabs: const [
                        Tab(text: "Month"),
                        Tab(text: "Time Frame"),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Tab Content - Make this flexible and scrollable
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildMonthTab(availableMonths, availableYears),
                        _buildTimeFrameTab(),
                      ],
                    ),
                  ),
                ),

                // Confirm Button - Fixed at bottom
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: SizedBox(
                    width: double.infinity,
                    child: AppElevatedButton(
                      text: "Confirm",
                      onPressed: _onConfirm,
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMonthTab(List<int> availableMonths, List<int> availableYears) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Month and Year Selection
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                      constraints: const BoxConstraints(maxHeight: 200),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: availableMonths.length,
                        itemBuilder: (context, index) {
                          final month = availableMonths[index];
                          final isSelected = selectedMonth == month;
                          final showDivider =
                              index < availableMonths.length - 1;

                          return Column(
                            children: [
                              ListTile(
                                dense: true,
                                selected: isSelected,
                                selectedTileColor:
                                    AppColors.primary.withOpacity(0.1),
                                title: Text(
                                  month.toString().padLeft(2, '0'),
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
                                    selectedMonth = month;
                                  });
                                },
                              ),
                              if (showDivider)
                                Divider(
                                  height: 1,
                                  color: Colors.grey.shade200,
                                ),
                            ],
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
                      constraints: const BoxConstraints(maxHeight: 200),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: availableYears.length,
                        itemBuilder: (context, index) {
                          final year = availableYears[index];
                          final isSelected = selectedYear == year;
                          final showDivider = index < availableYears.length - 1;

                          return Column(
                            children: [
                              ListTile(
                                dense: true,
                                selected: isSelected,
                                selectedTileColor:
                                    AppColors.primary.withOpacity(0.1),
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
                              ),
                              if (showDivider)
                                Divider(
                                  height: 1,
                                  color: Colors.grey.shade200,
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),
        ],
      ),
    );
  }

  Widget _buildTimeFrameTab() {
    return SingleChildScrollView(
      child: Column(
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

          const SizedBox(height: 35),
        ],
      ),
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
          showError(
            "Time range must not exceed 12 months",
          );
          return;
        }
        provider.filterByTimeFrame(startDate!, endDate!);
      }
    }

    Navigator.pop(context);
  }

  List<int> _getAvailableMonths(List<AllTransaction> transactions) {
    final months = <int>{};
    for (var tx in transactions) {
      months.add(tx.createdAt.month);
    }
    return months.toList()..sort();
  }

  List<int> _getAvailableYears(List<AllTransaction> transactions) {
    final years = <int>{};
    for (var tx in transactions) {
      years.add(tx.createdAt.year);
    }
    return years.toList()..sort((a, b) => b.compareTo(a)); // Newest first
  }
}
