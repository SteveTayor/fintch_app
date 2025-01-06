import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";

import "app_loading_indicator.dart";

void showLoading([String? text]) {
  cancelLoading();
  BotToast.showCustomLoading(
    // TODO(Mitchel): remove this line after you're done
    clickClose: true,
    backgroundColor: Colors.black54,
    toastBuilder: (cancelFunc) => AppLoadingIndicator(text: text),
  );
}

void cancelLoading() {
  BotToast.closeAllLoading();
}
