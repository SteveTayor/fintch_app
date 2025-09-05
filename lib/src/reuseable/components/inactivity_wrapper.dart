import "package:bot_toast/bot_toast.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../modules/authentication/login/views/login_screen.dart";
import "../../modules/authentication/sign_up/views/sign_up_screen.dart";
import "../../modules/more/more/provider/more_provider.dart";
import "../../modules/more/more/views/tawk_view.dart";
import "../../modules/onboarding/views/onboarding_screen.dart";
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

const excludedInactivityRoutes = {
  OnboardingScreen.routeName,
  SignUpScreen.routeName,
  LoginScreen.routeName,
  TawkChatScreen.routeName,
};

// class InactivityWrapper extends ConsumerStatefulWidget {
//   final Widget child;
//   const InactivityWrapper({required this.child, super.key});

//   @override
//   ConsumerState<InactivityWrapper> createState() => _InactivityWrapperState();
// }

// class _InactivityWrapperState extends ConsumerState<InactivityWrapper> {
//   bool _hasInitialized = false;
//   late final ValueNotifier<bool> _isLoggingOut = ValueNotifier(false);

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();

//     if (_hasInitialized) return;
//     _hasInitialized = true;

//     final currentRoute = ModalRoute.of(context)?.settings.name;
//     final isExcluded = excludedInactivityRoutes.contains(currentRoute);

//     if (isExcluded) return;

//     final authAsync = ref.read(authProvider);

//     // Only initialize if logged in and no errors
//     if (authAsync is AsyncData && (authAsync.value ?? false)) {
//       InactivityService.instance.initialize(
//         () => _handleInactivityLogout(),
//         onWarning: (remainingSeconds) {
//           // Optional: show warning countdown
//         },
//       );
//     } else {
//       InactivityService.instance.cancel();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authAsync = ref.watch(authProvider);
//     // Prevent multiple logouts
//     final isLoggingOut = ValueNotifier<bool>(false);

//     final currentRoute = ModalRoute.of(context)?.settings.name;

//     final isExcluded = excludedInactivityRoutes.contains(currentRoute);

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (authAsync is AsyncLoading || authAsync.hasError || isExcluded) return;

//       final isLoggedIn = authAsync.value ?? false;

//       if (isLoggedIn) {
//         InactivityService.instance.initialize(
//           () => _handleInactivityLogout(context, ref, isLoggingOut),
//           onWarning: (remainingSeconds) {
//             // Optionally handle warning UI here if needed
//           },
//         );
//       } else {
//         // Cancel timers and toasts when user is not logged in
//         InactivityService.instance.cancel();
//       }
//     });

//     return Listener(
//       behavior: HitTestBehavior.translucent,
//       onPointerDown: (_) {
//         final isLoggedIn = authAsync.value ?? false;
//         if (!isLoggedIn) return;
//         InactivityService.instance.userActivity(
//           () => _handleInactivityLogout(context, ref, isLoggingOut),
//           onWarning: (remainingSeconds) {
//             // Optionally handle warning UI here
//           },
//         );
//       },
//       child: child,
//     );
//   }

//   void _handleInactivityLogout(
//     BuildContext context,
//     WidgetRef ref,
//     ValueNotifier<bool> isLoggingOut,
//   ) async {
//     if (isLoggingOut.value) return;
//     isLoggingOut.value = true;

//     final cancelFunc = BotToast.showLoading();

//     try {
//       await ref.read(moreProvider).inactivityLogout();
//       cancelFunc();

//       BotToast.showText(
//         text: "Logged out due to inactivity",
//         contentColor: Colors.orange,
//         duration: const Duration(seconds: 3),
//       );
//     } catch (e) {
//       cancelFunc();
//       BotToast.showText(
//         text: "Logout failed: ${e.toString()}",
//         contentColor: Colors.red,
//         duration: const Duration(seconds: 3),
//       );
//       isLoggingOut.value = false;
//     }
//   }
// }
class InactivityWrapper extends ConsumerStatefulWidget {
  final Widget child;
  const InactivityWrapper({required this.child, super.key});

  @override
  ConsumerState<InactivityWrapper> createState() => _InactivityWrapperState();
}

class _InactivityWrapperState extends ConsumerState<InactivityWrapper>
    with WidgetsBindingObserver {
  bool _hasInitialized = false;
  late final ValueNotifier<bool> _isLoggingOut = ValueNotifier(false);
  final FocusNode _keyboardFocus = FocusNode();

  // 🔑 Track controllers to avoid duplicate listener registration
  final Set<TextEditingController> _trackedControllers = {};
  @override
  void initState() {
    super.initState();

    // register lifecycle observer (NEW)
    WidgetsBinding.instance.addObserver(this);

    // Listen for focus changes globally
    FocusManager.instance.addListener(_handleFocusChange);

    // Listen for hardware key presses (desktop/web)
    HardwareKeyboard.instance.addHandler((event) {
      if (event is KeyDownEvent) {
        _registerActivity();
      }
      return false;
    });
  }

  // NEW: handle app resume to check elapsed time while in background
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (!_hasInitialized) return;

    if (state == AppLifecycleState.resumed) {
      final authAsync = ref.read(authProvider);
      final isLoggedIn = authAsync is AsyncData && (authAsync.value ?? false);
      if (!isLoggedIn) return;

      // ask service to inspect elapsed time and call logout if needed
      InactivityService.instance.handleAppResumed(
        () => _handleInactivityLogout(),
        onWarning: (remainingSeconds) {
          // NOOP — no warning UI, leave empty
        },
      );
    }
  }

  // void _handleFocusChange() {
  //   final node = FocusManager.instance.primaryFocus;
  //   if (node != null && node.context != null) {
  //     final editableState =
  //         node.context!.findAncestorStateOfType<EditableTextState>();
  //     if (editableState != null) {
  //       final controller = editableState.widget.controller;
  //       controller.removeListener(_onTextChanged); // prevent duplicates
  //       controller.addListener(_onTextChanged);
  //     }
  //   }
  // }

  void _handleFocusChange() {
    final node = FocusManager.instance.primaryFocus;
    if (node?.context == null) return;

    final editableState =
        node!.context!.findAncestorStateOfType<EditableTextState>();
    if (editableState == null) return;

    final controller = editableState.widget.controller;

    // addng listener once, never remove
    if (!_trackedControllers.contains(controller)) {
      _trackedControllers.add(controller);
      controller.addListener(_onTextChanged);
    }
  }

  void _onTextChanged() {
    _registerActivity();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_hasInitialized) return;
    _hasInitialized = true;

    final currentRoute = ModalRoute.of(context)?.settings.name;
    final isExcluded = excludedInactivityRoutes.contains(currentRoute);

    if (isExcluded) return;

    final authAsync = ref.read(authProvider);

    // Only initialize if logged in and no errors
    if (authAsync is AsyncData && (authAsync.value ?? false)) {
      InactivityService.instance.initialize(
        () => _handleInactivityLogout(),
        onWarning: (remainingSeconds) {
          // Optional: show warning countdown
        },
      );
    } else {
      InactivityService.instance.cancel();
    }
  }

  void _registerActivity() {
    final authAsync = ref.read(authProvider);
    final isLoggedIn = authAsync.value ?? false;
    if (!isLoggedIn) return;

    InactivityService.instance.userActivity(
      () => _handleInactivityLogout(),
      onWarning: (remainingSeconds) {
        // Optional: show warning countdown
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _registerActivity(),
      child: widget.child,
    );
  }

  Future<void> _handleInactivityLogout() async {
    if (_isLoggingOut.value) return;
    _isLoggingOut.value = true;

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
      _isLoggingOut.value = false;
    }
  }

  @override
  void dispose() {
    // unregister lifecycle observer (FIXED)
    WidgetsBinding.instance.removeObserver(this);

    FocusManager.instance.removeListener(_handleFocusChange);
    // HardwareKeyboard.instance.removeHandler();
    InactivityService.instance.cancel();
    _isLoggingOut.dispose();
    _keyboardFocus.dispose();
    super.dispose();
  }
}
