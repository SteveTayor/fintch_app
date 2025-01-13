import "package:flutter/material.dart";

class ResendOtpTextButton extends StatefulWidget {
  const ResendOtpTextButton(
      {required this.text, required this.onResend, super.key,});

  final String text;
  final void Function() onResend;

  @override
  State<ResendOtpTextButton> createState() => _ResendOtpTextButtonState();
}

class _ResendOtpTextButtonState extends State<ResendOtpTextButton>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  final duration = const Duration(seconds: 29);

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: duration,
    );
    super.initState();
    startCountDown();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void startCountDown() {
    controller.reverse(from: controller.upperBound);
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (controller.isAnimating)
                TextButton(
                  onPressed: null,
                  child: Text(
                    "Resend in "
                    "${(controller.value * duration.inSeconds).round() + 1}s",
                  ),
                )
              else
                TextButton(
                  onPressed: () {
                    startCountDown();
                    widget.onResend();
                  },
                  child: Text(widget.text),
                ),
            ],
          );
        },
      ),
    );
  }
}
