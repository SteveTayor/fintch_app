import "package:flutter/material.dart";

import "../../configs/route_config.dart";

void showLendaDialog({Widget? dialog, EdgeInsets? insetPadding}) {
  showDialog(
    context: navigator.context,
    builder: (_) => Dialog(
      insetPadding: insetPadding ?? const EdgeInsets.symmetric(horizontal: 16),
      // contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: dialog,
      // content: content,
    ),
  );
}
