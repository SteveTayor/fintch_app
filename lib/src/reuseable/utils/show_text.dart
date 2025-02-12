import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";

void showText(String text) {
  BotToast.showText(text: text);
}

void showErrorText(String text) {
  BotToast.showText(
    text: text,
    contentColor: Colors.red.withValues(alpha: .9),
    textStyle: const TextStyle(
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  );
}
