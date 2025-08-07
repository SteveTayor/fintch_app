import "dart:async";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/route_config.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../dashboard/views/dashboard_screen.dart";
import "dotted_border.dart";

// class BillTransactionSuccessScreen extends ConsumerStatefulWidget {
//   static const String routeName = "/bill-transaction-success";

//   const BillTransactionSuccessScreen({super.key});

//   @override
//   ConsumerState<ConsumerStatefulWidget> createState() =>
//       _BillTransactionSuccessScreenState();
// }

// class _BillTransactionSuccessScreenState
//     extends ConsumerState<BillTransactionSuccessScreen> {
//   Timer? _redirectTimer;
//   int _countdown = 3; // 3 second countdown

//   @override
//   void initState() {
//     super.initState();
//     _startRedirectTimer();
//   }

//   void _startRedirectTimer() {
//     _redirectTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (_countdown > 1) {
//         setState(() {
//           _countdown--;
//         });
//       } else {
//         timer.cancel();
//         _redirectToDashboard();
//       }
//     });
//   }

//   Future<void> _redirectToDashboard() async {
//     if (mounted) {
//       // Clear the entire navigation stack and push dashboard
//       // Navigator.of(context).pushNamedAndRemoveUntil(
//       //   DashboardScreen.routeName,
//       //   (route) => false, // Remove all previous routes
//       // );
//       navigator.pushNamedAndRemoveUntil(
//         DashboardScreen.routeName,
//         (_) => false,
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _redirectTimer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               AppSvgImage(
//                 AppAssets.successCheckmark,
//                 width: context.width * .15,
//                 height: context.height * .15,
//               ),
//               const SizedBox(height: 40),
//               Text(
//                 "Transaction successful",
//                 style: context.textTheme.bodyMedium,
//               ),
//               const SizedBox(height: 40),
//               Text(
//                 "You will be redirected in $_countdown seconds",
//                 style: context.textTheme.bodySmall,
//               ),
//               const SizedBox(height: 20),
//               // Optional: Add a manual redirect button
//               TextButton(
//                 onPressed: _redirectToDashboard,
//                 child: const Text("Go to Dashboard"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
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
  int _countdown = 3;

  String? token; // For electricity
  bool isElectricity = false;
  bool _tokenCopied = false;

  @override
  void initState() {
    super.initState();

    // Extract token from arguments
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Map && args.containsKey("token")) {
        setState(() {
          token = args["token"];
          isElectricity = true;
        });
      }

      if (!isElectricity) {
        _startRedirectTimer();
      }
    });
  }

  void _startRedirectTimer() {
    _redirectTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 1) {
        setState(() => _countdown--);
      } else {
        timer.cancel();
        _redirectToDashboard();
      }
    });
  }

  Future<void> _redirectToDashboard() async {
    if (mounted) {
      unawaited(navigator.pushNamedAndRemoveUntil(
        DashboardScreen.routeName,
        (_) => false,
      ));
    }
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    super.dispose();
  }

  void _copyTokenToClipboard() {
    if (token != null) {
      Clipboard.setData(ClipboardData(text: token!));
      setState(() {
        _tokenCopied = true;
      });
      // showText("Token copied successfully!");

      // Reset the copied state after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            _tokenCopied = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: Scaffold(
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
                  "Bill Payment successful",
                  style: context.textTheme.bodyLarge
                      ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 40),
                if (isElectricity && token != null) ...[
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    // decoration: BoxDecoration(
                    //   borderRadius: BorderRadius.circular(16),
                    //   border: Border.all(
                    //     color: Colors.green,
                    //     width: 3,
                    //   ),
                    // ),
                    child: CustomPaint(
                      painter: DottedBorderPainter(),
                      child: Container(
                        // margin: const EdgeInsets.all(8),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey[300]!,
                            // width: 2,
                            strokeAlign: BorderSide.strokeAlignInside,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Here's your Meter Token",
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: Colors.grey[800],
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 16),
                            SelectableText(
                              token!,
                              style: context.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2.0,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 20),
                            GestureDetector(
                              onTap: _copyTokenToClipboard,
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    CupertinoIcons.square_fill_on_square_fill,
                                    color: AppColors.blue,
                                    size: 20,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    "Tap To Copy",
                                    style: TextStyle(
                                      color: AppColors.blue,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Copy Success Indicator
                  if (_tokenCopied)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Token Copied Successfully",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 40),

                  // Dashboard Button
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: SizedBox(
                      width: double.infinity,
                      child: AppElevatedButton(
                        onPressed: _redirectToDashboard,
                        text: "Go to Dashboard",
                      ),
                    ),
                  ),
                ] else ...[
                  Text(
                    "You will be redirected in $_countdown seconds",
                    style: context.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: SizedBox(
                      width: double.infinity,
                      child: AppElevatedButton(
                        onPressed: _redirectToDashboard,
                        text: "Go to Dashboard",
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
