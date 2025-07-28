import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../dashboard/views/dashboard_screen.dart";

class BillTransactionSuccessScreen extends ConsumerStatefulWidget {
  static const String routeName = "/bill-transaction-success";

  const BillTransactionSuccessScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BillTransactionSuccessScreenState();
}

class _BillTransactionSuccessScreenState
    extends ConsumerState<BillTransactionSuccessScreen> {
  Timer? _redirectTimer;
  int _countdown = 3; // 3 second countdown

  @override
  void initState() {
    super.initState();
    _startRedirectTimer();
  }

  void _startRedirectTimer() {
    _redirectTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 1) {
        setState(() {
          _countdown--;
        });
      } else {
        timer.cancel();
        _redirectToDashboard();
      }
    });
  }

  Future<void> _redirectToDashboard() async {
    if (mounted) {
      // Clear the entire navigation stack and push dashboard
      // Navigator.of(context).pushNamedAndRemoveUntil(
      //   DashboardScreen.routeName,
      //   (route) => false, // Remove all previous routes
      // );
      navigator.pushNamedAndRemoveUntil(
        DashboardScreen.routeName,
        (_) => false,
      );
    }
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppSvgImage(
                AppAssets.successCheckmark,
                width: context.width * .15,
                height: context.height * .15,
              ),
              const SizedBox(height: 40),
              Text(
                "Transaction successful",
                style: context.textTheme.bodyMedium,
              ),
              const SizedBox(height: 40),
              Text(
                "You will be redirected in $_countdown seconds",
                style: context.textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              // Optional: Add a manual redirect button
              TextButton(
                onPressed: _redirectToDashboard,
                child: const Text("Go to Dashboard"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
