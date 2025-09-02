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
    return SafeArea(
      child: SizedBox(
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
      ),
    );
  }
}

// Alternative approach using MediaQuery for more control
class BottomNavForButtonsAlternative extends StatelessWidget {
  const BottomNavForButtonsAlternative({
    required this.child,
    this.height = 70,
    super.key,
  });

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Container(
      height: height + bottomPadding,
      padding: EdgeInsets.only(
        left: 32,
        right: 32,
        bottom: bottomPadding + 16, // 16 is additional spacing
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            child,
          ],
        ),
      ),
    );
  }
}
