import "package:flutter/material.dart";

class BottomNavForButtons extends StatelessWidget {
  const BottomNavForButtons({
    required this.child,
    this.height = 70,
    super.key,
  });

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
