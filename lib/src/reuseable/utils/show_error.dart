import "package:flutter/material.dart";

import "../../configs/route_config.dart";
import "../components/error_dialog/error_dialog.dart";
import "../components/loading/show_loading.dart";

void showError(
  Object error, {
  bool barrierDismissible = false,
  void Function()? onTryAgain,
}) {
  cancelLoading();
  showDialog(
    context: navigator.context,
    builder: (_) => AlertDialog(
      content: ErrorDialog(
        title: "Oops!",
        message: error.toString(),
        onTryAgain: onTryAgain,
      ),
    ),
    barrierDismissible: barrierDismissible,
  );
}
