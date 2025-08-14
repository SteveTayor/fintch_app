import "package:flutter/material.dart";

import "../../configs/route_config.dart";
import "../components/error_dialog/error_dialog.dart";
import "../components/loading/show_loading.dart";

// void showError(
//   Object error, {
//   bool barrierDismissible = false,
//   void Function()? onTryAgain,
// }) {
//   cancelLoading();
//   showDialog(
//     context: navigator.context,
//     builder: (_) => AlertDialog(
//       content: ErrorDialog(
//         title: "Oops!",
//         message: error.toString(),
//         onTryAgain: onTryAgain,
//       ),
//     ),
//     barrierDismissible: barrierDismissible,
//   );
// }

void showError(
  Object error, {
  bool barrierDismissible = false,
  void Function()? onTryAgain,
  int autoDismissSeconds = 5, // time before auto dismiss
}) {
  cancelLoading();
  // Capture a context specific to the dialog
  BuildContext? dialogContext;
  // Show the dialog
  showDialog(
      context: navigator.context,
      barrierDismissible: barrierDismissible,
      builder: (context) {
        dialogContext = context;
        return AlertDialog(
          content: ErrorDialog(
            title: "Oops!",
            message: error.toString(),
            onTryAgain: onTryAgain,
          ),
        );
      });

  // Schedule auto-dismiss
  // Future.delayed(Duration(seconds: autoDismissSeconds), () {
  //   if (navigator.context.mounted) {
  //     // Check if the dialog is still visible
  //     if (ModalRoute.of(navigator.context)?.isCurrent != true) {
  //       Navigator.of(navigator.context, rootNavigator: true).pop();
  //     }
  //   }
  // });
  // Schedule auto-dismiss
  Future.delayed(Duration(seconds: autoDismissSeconds), () {
    if (dialogContext != null && dialogContext!.mounted) {
      Navigator.of(dialogContext!, rootNavigator: true).pop();
    }
  });
}
