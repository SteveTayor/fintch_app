import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

class UnkownScreen extends ConsumerWidget {
  static const routeName = "/unkown";

  const UnkownScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Scaffold(
      body: Center(
        child: Text(
          "404\npage not found",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
