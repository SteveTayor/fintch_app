import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../configs/app_assets.dart';
import "../../../../configs/route_config.dart";
import '../../../../reuseable/components/app_svg_image.dart';
import '../../../../reuseable/utils/extensions/context_extension.dart';
import '../../../dashboard/providers/dashboard_provider.dart';
import "../../../dashboard/views/dashboard_screen.dart";

class TransactionSuccessfulScreen extends ConsumerStatefulWidget {
  static const routeName = "/transaction_successful";
  const TransactionSuccessfulScreen({Key? key}) : super(key: key);

  @override
  _TransactionSuccessfulScreenState createState() =>
      _TransactionSuccessfulScreenState();
}

class _TransactionSuccessfulScreenState
    extends ConsumerState<TransactionSuccessfulScreen> {
  @override
  void initState() {
    super.initState();
    // wait 3 seconds, then send user to dashboard tab #2
    Future.delayed(const Duration(seconds: 3), () {
      ref.read(dashboardProvider.notifier).onDestinationSelected(0);
      navigator.pushNamedAndRemoveUntil(
        DashboardScreen.routeName,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        children: [
          const SizedBox(height: 64),
          Center(child: AppSvgImage(AppAssets.successCheckmark)),
          const SizedBox(height: 30),
          Center(
            child: Text(
              "Transaction successful",
              style: context.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              "Your investment transaction has been\n"
              "successfully processed.\n\n"
              "Your account will be credited in\n"
              "24 hours",
              style: context.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
