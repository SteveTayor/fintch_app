import "package:flutter/material.dart";

class AccountNameLoadingIndicator extends StatelessWidget {
  const AccountNameLoadingIndicator(this.isLoading, {super.key});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return const SizedBox.shrink();
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox.square(
          dimension: 15,
          child: Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        SizedBox(width: 8),
      ],
    );
  }
}
