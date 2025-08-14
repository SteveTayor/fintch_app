import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";

import "../inactivity_wrapper.dart";
import "app_loading_indicator.dart";

void showLoading([String? text]) {
  cancelLoading();
  BotToast.showCustomLoading(
    // TODO(Mitchel): remove this line after you're done

    backgroundColor: Colors.black54,
    toastBuilder: (cancelFunc) =>
        InactivityWrapper(child: AppLoadingIndicator(text: text)),
  );
}

void cancelLoading() {
  BotToast.closeAllLoading();
}
