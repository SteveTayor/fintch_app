import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../modules/more/more/provider/more_provider.dart";
import "../../services/inactivity/inactivity_service.dart";

class InactivityWrapper extends ConsumerWidget {
  final Widget child;
  const InactivityWrapper({required this.child, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) {
        InactivityService.instance.userActivity(() {
          ref.read(moreProvider).performLogout();
        });
      },
      child: child,
    );
  }
}
