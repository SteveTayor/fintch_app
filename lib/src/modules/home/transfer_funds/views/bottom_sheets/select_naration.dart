import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/bottom_sheet_scroll_pin.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class SelectNarationBottomSheet extends StatefulWidget {
  const SelectNarationBottomSheet({
    required this.height,
    required this.narrations,
    super.key,
  });

  final double height;
  final List<String> narrations;

  @override
  State<SelectNarationBottomSheet> createState() =>
      _SelectNarationBottomSheetState();
}

class _SelectNarationBottomSheetState extends State<SelectNarationBottomSheet> {
  List<String> filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = widget.narrations;
  }

  // void onChanged(String? query) {
  //   if (query == null || query.isEmpty) {
  //     setState(() => filtered = widget.narrations);
  //     return;
  //   }
  //   setState(() {
  //     filtered = widget.narrations
  //         .where((narration) =>
  //             narration.toLowerCase().contains(query.toLowerCase()))
  //         .toList();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(90),
          child: Column(
            children: [
              const BottomSheetScrollPin(),
              const SizedBox(height: 10),
              const Text("Narration"),
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  "Choose Category",
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: SizedBox(
          height: widget.height,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Wrap(
                spacing: 12, // Horizontal spacing between chips
                runSpacing: 4, // Vertical spacing between rows
                alignment:
                    WrapAlignment.center, // Centers the chips horizontally
                children: [
                  for (int i = 0; i < filtered.length; i++)
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context, filtered[i]);
                      },
                      child: Chip(
                        label: Text(filtered[i]),
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        labelStyle: const TextStyle(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(20), // Rounded pill shape
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
