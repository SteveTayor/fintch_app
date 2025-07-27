import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../modules/more/more/provider/more_provider.dart";
import "../../services/firebase/auth_provider.dart";
import "../../services/inactivity/inactivity_service.dart";

// class InactivityWrapper extends ConsumerWidget {
//   final Widget child;
//   const InactivityWrapper({required this.child, super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Listener(
//       behavior: HitTestBehavior.translucent,
//       onPointerDown: (_) {
//         InactivityService.instance.userActivity(() {
//           ref.read(moreProvider).performLogout();
//         });
//       },
//       child: child,
//     );
//   }
// }

// Updated wrapper
class InactivityWrapper extends ConsumerWidget {
  final Widget child;
  const InactivityWrapper({required this.child, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authAsync = ref.watch(authProvider);
    // Prevent multiple logouts
    final isLoggingOut = ValueNotifier<bool>(false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (authAsync is AsyncLoading || authAsync.hasError) return;

      final isLoggedIn = authAsync.value ?? false;

      if (isLoggedIn) {
        InactivityService.instance.initialize(
          () => _handleInactivityLogout(context, ref, isLoggingOut),
          onWarning: (remainingSeconds) {
            // Optionally handle warning UI here if needed
          },
        );
      } else {
        // Cancel timers and toasts when user is not logged in
        InactivityService.instance.cancel();
      }
    });

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) {
        final isLoggedIn = authAsync.value ?? false;
        if (!isLoggedIn) return;
        InactivityService.instance.userActivity(
          () => _handleInactivityLogout(context, ref, isLoggingOut),
          onWarning: (remainingSeconds) {
            // Optionally handle warning UI here
          },
        );
      },
      child: child,
    );
  }

  void _handleInactivityLogout(
    BuildContext context,
    WidgetRef ref,
    ValueNotifier<bool> isLoggingOut,
  ) async {
    if (isLoggingOut.value) return;
    isLoggingOut.value = true;

    final cancelFunc = BotToast.showLoading();

    try {
      await ref.read(moreProvider).inactivityLogout();
      cancelFunc();

      BotToast.showText(
        text: "Logged out due to inactivity",
        contentColor: Colors.orange,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      cancelFunc();
      BotToast.showText(
        text: "Logout failed: ${e.toString()}",
        contentColor: Colors.red,
        duration: const Duration(seconds: 3),
      );
      isLoggingOut.value = false;
    }
  }
}
