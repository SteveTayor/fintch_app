import "package:flutter/material.dart";

import "../../configs/route_config.dart";
import "../../configs/theme/app_colors.dart";
import "../components/bottom_sheet_scroll_pin.dart";

Future<T?> openBottomSheet<T>({
  Widget? sheet,
  Widget? rawSheet,
  bool isDismissible = true,
  double height = 500,
}) {
  final context = navigator.context;
  return showModalBottomSheet<T>(
    context: context,
    builder: (_) => Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        height: height,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: rawSheet ??
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Center(child: BottomSheetScrollPin()),
                  ),
                  if (sheet != null) sheet,
                ],
              ),
            ),
      ),
    ),
    backgroundColor: AppColors.transparent,
    isDismissible: isDismissible,
    isScrollControlled: true,
    useRootNavigator: true,
  );
}
