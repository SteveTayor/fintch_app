import "dart:async";
import "dart:io";
import "dart:ui" as ui;

import "package:flutter/material.dart";
import "package:flutter/rendering.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart'
    as saver; // For saving to gallery
import "package:path_provider/path_provider.dart";
import "package:permission_handler/permission_handler.dart";
import "package:share_plus/share_plus.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../provider/transaction_reciept_provider.dart";
import "../../state/transaction_receipt_state.dart";

class TransactionReceiptShareScreen extends ConsumerStatefulWidget {
  static const routeName = "/transaction_receipt_share";
  final TransactionReceiptState state;

  const TransactionReceiptShareScreen({required this.state, super.key});

  @override
  ConsumerState<TransactionReceiptShareScreen> createState() =>
      _TransactionReceiptShareScreenState();
}

class _TransactionReceiptShareScreenState
    extends ConsumerState<TransactionReceiptShareScreen> {
  final GlobalKey _repaintKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Set immersive mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    // Capture and share after widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 300));
      _captureAndShare();
    });
  }

  @override
  void dispose() {
    // Restore UI mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  /// 1. Capture the rendered receipt widget as a PNG
  /// 2. Attempt to share it via `share_plus`
  /// 3. If sharing fails or is cancelled, fall back to saving into the gallery
  Future<void> _captureAndShare() async {
    try {
      // ─── PERMISSIONS ──────────────────────────────────────────────────────
      // if (Platform.isAndroid) {
      //   // Android ≤ 12: WRITE_EXTERNAL_STORAGE, Android 13+: READ_MEDIA_IMAGES
      //   final status = await Permission.storage.request();
      //   if (!status.isGranted) {
      //     _showError(
      //       "Storage permission is required to save or share the receipt.",
      //     );
      //     return;
      //   }
      // }

      // ─── RENDERED WIDGET BOUNDARY ──────────────────────────────────────────
      final boundary = _repaintKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        _showError("Unable to capture receipt: boundary not ready.");
        return;
      }

      // ─── CONVERT TO PNG BYTES ─────────────────────────────────────────────
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) {
        _showError("Failed to convert receipt to image.");
        return;
      }
      final Uint8List pngBytes = byteData.buffer.asUint8List();

      // ─── WRITE TO TEMP FILE ───────────────────────────────────────────────
      final Directory tempDir = await getTemporaryDirectory();
      final String filePath =
          "${tempDir.path}/tradelenda_receipt_${widget.state.reference}.png";
      final File file = File(filePath);
      await file.writeAsBytes(pngBytes);

      // ─── ATTEMPT TO SHARE ─────────────────────────────────────────────────
      try {
        // final ShareResult result = await SharePlus.instance.share(
        //   ShareParams(
        //     text:
        //         "Receipt #${widget.state.reference} — ₦${widget.state.amount.formatMoney}",
        //     subject: "Transaction Receipt",
        //     files: [
        //       XFile(file.path,
        //           name: "tradelenda_receipt_${widget.state.reference}.png"),
        //     ],
        //   ),
        // );
        final result = await Share.shareXFiles(
          [
            XFile(
              file.path,
              name: "tradelenda_receipt_${widget.state.reference}.png",
            ),
          ],
          text:
              "Receipt #${widget.state.reference} — ₦${widget.state.amount.formatMoney}",
          subject: "Transaction Receipt",
        );

        if (result.status == ShareResultStatus.success) {
          debugPrint("Share successful");
        } else {
          debugPrint("Share cancelled or failed: ${result.status}");
          // Fallback to gallery if user cancelled or share failed
          await _saveToGallery(pngBytes);
        }
      } catch (e) {
        debugPrint("SharePlus exception: $e");
        // If any exception occurs in sharing, fallback
        await _saveToGallery(pngBytes);
      }
      // ─── NAVIGATE BACK ───────────────────────────────────────────────────
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      // If any unexpected error happens, log or show a user message
      debugPrint("Error capturing/sharing receipt: $e");
      // _showError("An unexpected error occurred.");
      if (mounted) Navigator.of(context).pop();
    }
  }

  /// Saves the file at [path] into the user’s gallery using
  /// `image_gallery_saver_plus`. Shows a confirmation upon success.

  Future<void> _saveToGallery(Uint8List pngBytes) async {
    try {
      final result = await saver.ImageGallerySaverPlus.saveImage(
        pngBytes,
        name: "tradelenda_receipt_${widget.state.reference}",
      );

      if (result['isSuccess'] == true) {
        showText("Receipt saved to gallery 📸");
      } else {
        _showError("Failed to save receipt to gallery.");
      }
    } catch (e) {
      debugPrint("Error saving to gallery: $e");
    }
  }

  /// Centralized error display (e.g. SnackBar, Toast, etc.)
  void _showError(String message) {
    if (mounted) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text(message)),
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: SafeArea(
        child: AppScaffold(
          body: RepaintBoundary(
            key: _repaintKey,
            child: TransactionReceiptWidget(isForSharing: true),
          ),
        ),
      ),
    );
  }
}

class TransactionReceiptWidget extends ConsumerWidget {
  static final GlobalKey repaintKey = GlobalKey();
  final bool isForSharing;
  const TransactionReceiptWidget({this.isForSharing = false, super.key});
  String maskAccountNumber(String accountNumber) {
    if (accountNumber.length <= 4) return accountNumber;
    String last4 = accountNumber.substring(accountNumber.length - 4);
    String masked = "*" * (accountNumber.length - 4);
    return masked + last4;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(transactionReceiptProvider).state;
    final showFallbackRecipient = ref.watch(showFallbackRecipientProvider);
    final showFallbackSender = ref.watch(showFallbackSenderProvider);

    // Strict validation: all fields must be non-empty and not "false" or "—"
    bool isValidRecipient = state.beneficiaryName.isNotEmpty &&
        state.beneficiaryName != "false" &&
        state.beneficiaryName != "—" &&
        state.beneficiaryBank.isNotEmpty &&
        state.beneficiaryBank != "false" &&
        state.beneficiaryBank != "—" &&
        state.beneficiaryAccount.isNotEmpty &&
        state.beneficiaryAccount != "—";

    bool isValidSender = state.senderAccountName.isNotEmpty &&
        state.senderAccountName != "false" &&
        state.senderAccountName != "—" &&
        state.senderAccountBank.isNotEmpty &&
        state.senderAccountBank != "false" &&
        state.senderAccountBank != "—" &&
        state.senderAccountNumber.isNotEmpty &&
        state.senderAccountNumber != "—";

    return RepaintBoundary(
      key: repaintKey,
      child: Container(
        height: context.height * 0.80,
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(0),
          child: Stack(
            children: [
              // Watermark Layer (Diagonal Pattern)
              _buildWatermarkLayer(),
              Column(
                // mainAxisSize: MainAxisSize.max,
                children: [
                  // Header Section with Blue Background
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(color: Color(0xFF376FAD)),
                    child: Stack(
                      children: [
                        // Watermark
                        Positioned(
                          right: -30,
                          top: -10,
                          child: Opacity(
                            opacity: 0.1,
                            child: AppSvgImage(
                              AppAssets.fullLogo,
                              width: 120,
                              height: 120,
                            ),
                          ),
                        ),
                        // Header Content
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              // Logo and Title
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  AppSvgImage(
                                    AppAssets.whiteTradelendaFullLogo,
                                    width: 80,
                                    height: 30,
                                  ),
                                  const Text(
                                    "Transaction Receipt",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  // Amount
                  Text(
                    "${state.isCredit ? '+' : ''}₦${state.amount.formatMoney}",
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Status
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      // color: _getStatusColor(state.statusText).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      // border: Border.all(
                      //   color: _getStatusColor(state.statusText),
                      //   width: 1,
                      // ),
                    ),
                    child: Text(
                      state.statusText,
                      style: TextStyle(
                        color: _getStatusColor(state.statusText),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  const Divider(),
                  // Details Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Recipient Details
                        // Row(
                        //   children: [
                        //     _buildSectionHeader("Recipient Details"),
                        //     const SizedBox(width: 12),
                        //     Expanded(
                        //       child: _buildDetailRow(
                        //         "",
                        //         // 'Account Name | Bank Name | Account No.',
                        //         '${state.beneficiaryName != "false" ? state.beneficiaryName : "Account Name"} | '
                        //             '${state.beneficiaryBank != "false" ? state.beneficiaryBank : "Bank Name"} | '
                        //             '${state.beneficiaryAccount != "—" ? '\n${maskAccountNumber(state.beneficiaryAccount)}' : "Account No."}',
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        // const SizedBox(height: 20),

                        // // Sender Details
                        // Row(
                        //   children: [
                        //     _buildSectionHeader("Sender Details"),
                        //     const SizedBox(width: 12),
                        //     Expanded(
                        //       flex: 3,
                        //       child: _buildDetailRow(
                        //         "",
                        //         // 'Account Name | GTBank Plc | Account No.',
                        //         "${state.senderAccountName} | ${state.senderAccountBank} | \n ${maskAccountNumber(state.senderAccountNumber)}",
                        //       ),
                        //     ),
                        //   ],
                        // ),

                        // Recipient Row
                        if (isForSharing
                            ? isValidRecipient
                            : (isValidRecipient || showFallbackRecipient)) ...[
                          Row(
                            children: [
                              _buildSectionHeader("Recipient Details"),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildDetailRow(
                                  "",
                                  '${isValidRecipient ? state.beneficiaryName : "Account Name"} | '
                                      '${isValidRecipient ? state.beneficiaryBank : "Bank Name"} | '
                                      '${isValidRecipient ? '\n${maskAccountNumber(state.beneficiaryAccount)}' : "Account No."}',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],

                        // Sender Row
                        if (isForSharing
                            ? isValidSender
                            : (isValidSender || showFallbackSender)) ...[
                          Row(
                            children: [
                              _buildSectionHeader("Sender Details"),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildDetailRow(
                                  "",
                                  '${isValidSender ? state.senderAccountName : "Account Name"} | '
                                      '${isValidSender ? state.senderAccountBank : "Bank Name"} | '
                                      '${isValidSender ? '\n${maskAccountNumber(state.senderAccountNumber)}' : "Account No."}',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],

                        // Transaction Date
                        Row(
                          children: [
                            _buildSectionHeader("Transaction Date"),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildDetailRow(
                                "",
                                state.transactionDate.transactionFormattedDate,
                              ),
                            ),
                          ],
                        ),

                        if (state.utilityToken != null &&
                            state.utilityToken!.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              _buildSectionHeader("Electricity Token"),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildDetailRow("", state.utilityToken!),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 20),

                        // Transaction Number
                        Row(
                          children: [
                            _buildSectionHeader("Transaction Number"),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Flexible(
                                    child: Text(
                                      state.reference,
                                      softWrap: true,
                                      textAlign: TextAlign.end,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF333333),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.copy,
                                    size: 16,
                                    color: Color(0xFF054B99),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),
                        const Divider(),
                        // Footer Text
                        const Text(
                          "Grow your business with trade Lenda. Get free transfers, withdrawals, bill payments, 6hours approved loans and good interest on you investment with us.",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF666666),
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "24/7 support. Call: 07000000000",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF666666),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  _buildReceiptCutEdge(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReceiptCutEdge() {
    return SizedBox(
      height: 10,
      width: double.infinity,
      child: CustomPaint(
        painter: ReceiptCutPainter(),
        size: const Size(double.infinity, 10),
      ),
    );
  }

  // New method to build the watermark layer
  Widget _buildWatermarkLayer() {
    return IgnorePointer(
      // Prevents watermark from interfering with taps
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          textDirection: TextDirection.ltr,
          spacing: 60, // Horizontal spacing between watermarks
          runSpacing: 50, // Vertical spacing between rows
          children: List.generate(
            250, // Total number of watermarks (adjust as needed)
            (index) {
              return Transform.rotate(
                angle: -0.50, // 45 degrees in radians (diagonal)
                child: Opacity(
                  opacity: 0.05, // Very subtle opacity
                  child: AppSvgImage(
                    AppAssets.fullLogo,
                    width: 40,
                    height: 40,
                    // color: Colors.grey, // Optional: tint for better visibility
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        color: Color(0xFF888888),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
          ),
        if (label.isNotEmpty) const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.right,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF333333),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "successful":
      case "completed":
      case "success":
        return const Color(0xFF4CAF50);
      case "pending":
      case "processing":
        return const Color(0xFFFF9800);
      case "failed":
      case "declined":
      case "cancelled":
        return const Color(0xFFF44336);
      default:
        return const Color(0xFF9E9E9E);
    }
  }
}

class ReceiptCutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.blue
      ..style = PaintingStyle.fill;

    final path = Path();

    // Create the zigzag pattern for receipt cut edge
    double zigzagWidth = 24; // Width of each zigzag tooth
    double zigzagHeight = 12; // Height of each zigzag tooth

    // Start from bottom left
    path.moveTo(0, size.height);

    // Draw zigzag pattern across the top edge
    for (double x = 0; x < size.width; x += zigzagWidth) {
      double nextX = (x + zigzagWidth).clamp(0.0, size.width);

      // Create the zigzag tooth pointing up
      path.lineTo(x + zigzagWidth / 2, size.height - zigzagHeight);
      path.lineTo(nextX, size.height);
    }

    // Complete the shape by going to top right, then top left, then back to start
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
