import "dart:math" as math;

import "package:flutter/material.dart";
import "package:flutter/services.dart";

import "components/paper_clipper.dart";
import "model/card_piece_enum.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "dart:math" as math;

// Particle class
class Particle {
  final double startX, startY;
  final double targetX, targetY;
  final double size;
  final Color color;
  final double delay;

  Particle({
    required this.startX,
    required this.startY,
    required this.targetX,
    required this.targetY,
    required this.size,
    required this.color,
    required this.delay,
  });
}

// Custom painter for card aesthetics/background pattern
class CardAestheticsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Draw some subtle decorative lines
    final path = Path();
    path.moveTo(size.width * 0.7, 0);
    path.quadraticBezierTo(
        size.width * 0.9, size.height * 0.3, size.width, size.height * 0.6);

    canvas.drawPath(path, paint);

    // Add some circles
    canvas.drawCircle(
        Offset(size.width * 0.8, size.height * 0.2), size.width * 0.08, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ParticleAssemblyBalanceCard extends StatefulWidget {
  const ParticleAssemblyBalanceCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.actionText,
    required this.onToggleBalanceVisibility,
    required this.onActionButtonPressed,
    required this.onTransactionHistory,
    required this.label,
    this.textColor = Colors.black,
    this.backgroundColor = const Color(0xFFF7F7FC),
    this.hasGradient = false,
    super.key,
    this.showAccountDetails = false,
    this.accountNumber,
    this.amountColor,
    this.buttonBackgroundColor,
    this.actionTextColor,
    this.isVisible = false,
    this.assemblyDuration = const Duration(milliseconds: 2000),
    this.particleCount = 80,
  });

  final String title;
  final String amount;
  final String icon;
  final String actionText;
  final Color backgroundColor;
  final Color textColor;
  final Color? amountColor;
  final Color? buttonBackgroundColor;
  final Color? actionTextColor;
  final bool hasGradient;
  final bool showAccountDetails;
  final String? accountNumber;
  final void Function() onToggleBalanceVisibility;
  final void Function() onActionButtonPressed;
  final void Function() onTransactionHistory;
  final bool isVisible;
  final String label;
  final Duration assemblyDuration;
  final int particleCount;

  @override
  State<ParticleAssemblyBalanceCard> createState() =>
      _ParticleAssemblyBalanceCardState();
}

class _ParticleAssemblyBalanceCardState
    extends State<ParticleAssemblyBalanceCard> with TickerProviderStateMixin {
  late AnimationController _assemblyController;
  late AnimationController _contentController;
  late Animation<double> _assemblyProgress;
  late Animation<double> _contentFade;

  List<Particle> _particles = [];
  bool _showContent = false;
  double _cardWidth = 0;
  double _cardHeight = 0;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    // Delay particle generation until we have dimensions
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _generateParticles();
      _startAssembly();
    });
  }

  void _initializeAnimations() {
    _assemblyController = AnimationController(
      duration: widget.assemblyDuration,
      vsync: this,
    );

    _contentController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _assemblyProgress = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _assemblyController,
      curve: Curves.easeInOut,
    ));

    _contentFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _contentController,
      curve: Curves.easeIn,
    ));

    _assemblyProgress.addListener(() {
      if (mounted) {
        setState(() {});

        // Start showing content when assembly is 70% complete
        if (_assemblyProgress.value > 0.7 && !_showContent) {
          _showContent = true;
          _contentController.forward();
        }
      }
    });
  }

  void _generateParticles() {
    if (_cardWidth == 0 || _cardHeight == 0) return;

    final random = math.Random();

    _particles = List.generate(widget.particleCount, (index) {
      // Generate random start positions around the card edges
      late double startX, startY;
      late double targetX, targetY;

      // Random positions outside the card area
      final side = random.nextInt(4);
      switch (side) {
        case 0: // Top
          startX = random.nextDouble() * _cardWidth;
          startY = -random.nextDouble() * 150 - 30;
          break;
        case 1: // Right
          startX = _cardWidth + random.nextDouble() * 150 + 30;
          startY = random.nextDouble() * _cardHeight;
          break;
        case 2: // Bottom
          startX = random.nextDouble() * _cardWidth;
          startY = _cardHeight + random.nextDouble() * 150 + 30;
          break;
        case 3: // Left
          startX = -random.nextDouble() * 150 - 30;
          startY = random.nextDouble() * _cardHeight;
          break;
      }

      // Random target positions within the card
      targetX = random.nextDouble() * _cardWidth;
      targetY = random.nextDouble() * _cardHeight;

      // Create particle colors based on card type
      Color particleColor;
      if (widget.hasGradient) {
        particleColor = Color.lerp(const Color(0xFF010C4D),
            const Color(0xFF0384FF), random.nextDouble())!;
      } else if (widget.backgroundColor == const Color(0xFF06A77D)) {
        // Investment card - use green variations
        particleColor = Color.lerp(const Color(0xFF06A77D).withOpacity(0.7),
            const Color(0xFF04D09A).withOpacity(0.7), random.nextDouble())!;
      } else {
        // Wallet card - use blue variations
        particleColor = Color.lerp(const Color(0xFF054B99).withOpacity(0.6),
            const Color(0xFF0384FF).withOpacity(0.6), random.nextDouble())!;
      }

      return Particle(
        startX: startX,
        startY: startY,
        targetX: targetX,
        targetY: targetY,
        size: random.nextDouble() * 6 + 2, // Size between 2-8
        color: particleColor,
        delay: random.nextDouble() * 0.4, // Stagger the particles
      );
    });
  }

  void _startAssembly() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _assemblyController.forward();
      }
    });
  }

  Future<void> _copyAccountNumber() async {
    if (widget.accountNumber != null) {
      await Clipboard.setData(ClipboardData(text: widget.accountNumber!));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account number copied!")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    _cardWidth = MediaQuery.of(context).size.width * 0.8;
    _cardHeight = MediaQuery.of(context).size.height * 0.25;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
      child: SizedBox(
        width: _cardWidth,
        height: _cardHeight,
        child: Stack(
          clipBehavior: Clip.none, // Allow particles to show outside bounds
          children: [
            // Particle layer - render particles first
            ..._particles.map((particle) {
              final progress = math.max(
                  0.0,
                  math.min(
                      1.0,
                      (_assemblyProgress.value - particle.delay) /
                          (1.0 - particle.delay)));

              if (progress <= 0) return const SizedBox.shrink();

              final currentX = particle.startX +
                  (particle.targetX - particle.startX) *
                      Curves.easeInOut.transform(progress);
              final currentY = particle.startY +
                  (particle.targetY - particle.startY) *
                      Curves.easeInOut.transform(progress);

              // Keep particles visible longer
              final opacity =
                  progress < 0.85 ? 1.0 : (1.0 - (progress - 0.85) * 6.67);

              return Positioned(
                left: currentX,
                top: currentY,
                child: Opacity(
                  opacity: opacity.clamp(0.0, 1.0),
                  child: Container(
                    width: particle.size,
                    height: particle.size,
                    decoration: BoxDecoration(
                      color: particle.color,
                      borderRadius: BorderRadius.circular(particle.size / 2),
                      boxShadow: [
                        BoxShadow(
                          color: particle.color.withOpacity(0.3),
                          blurRadius: 2,
                          spreadRadius: 0.5,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),

            // Main card - appears as particles settle
            AnimatedOpacity(
              opacity: _assemblyProgress.value > 0.5
                  ? math.min(1.0, (_assemblyProgress.value - 0.5) * 2.0)
                  : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Container(
                width: _cardWidth,
                height: _cardHeight,
                decoration: BoxDecoration(
                  color: widget.backgroundColor,
                  border: Border.all(color: const Color(0xFFD9DBE9)),
                  borderRadius: BorderRadius.circular(20),
                  gradient: !widget.hasGradient
                      ? null
                      : const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF010C4D),
                            Color(0xFF0384FF),
                          ],
                        ),
                ),
                child: Stack(
                  children: [
                    // Background aesthetic pattern
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: CustomPaint(
                          painter: CardAestheticsPainter(),
                        ),
                      ),
                    ),

                    // Card content with fade-in animation
                    FadeTransition(
                      opacity: _contentFade,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Header section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Icon placeholder - you can replace with actual icon
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          color:
                                              widget.textColor.withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Icon(
                                          // Use different icons based on card type
                                          widget.title.contains('Wallet')
                                              ? Icons
                                                  .account_balance_wallet_outlined
                                              : widget.title.contains('Loan')
                                                  ? Icons
                                                      .monetization_on_outlined
                                                  : Icons.trending_up_outlined,
                                          size: 16,
                                          color:
                                              widget.textColor.withOpacity(0.7),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 12),
                                        child: Text(
                                          widget.title,
                                          style: TextStyle(
                                            color: widget.textColor,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Transform.flip(
                                        flipX: true,
                                        child: IconButton(
                                          onPressed:
                                              widget.onToggleBalanceVisibility,
                                          visualDensity: VisualDensity.compact,
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: Icon(
                                            widget.isVisible
                                                ? Icons.remove_red_eye_outlined
                                                : Icons.visibility_off_outlined,
                                            size: 18,
                                            color: widget.amountColor ??
                                                widget.textColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: widget.onTransactionHistory,
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  icon: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 10,
                                    color: widget.textColor.withOpacity(0.7),
                                  ),
                                  iconAlignment: IconAlignment.end,
                                  label: Text(
                                    "${widget.label} History",
                                    style: TextStyle(
                                      color: widget.textColor.withOpacity(0.7),
                                      fontWeight: FontWeight.normal,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Amount section
                            Text(
                              "₦${widget.amount}",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: widget.amountColor ?? widget.textColor,
                              ),
                            ),

                            // Bottom section
                            SizedBox(
                              height: 40,
                              child: Stack(
                                children: [
                                  // Action button
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: ElevatedButton(
                                      onPressed: widget.onActionButtonPressed,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            widget.buttonBackgroundColor ??
                                                (widget.hasGradient
                                                    ? Colors.white
                                                    : const Color(0xFF054B99)),
                                        foregroundColor:
                                            widget.actionTextColor ??
                                                (widget.hasGradient
                                                    ? Colors.black
                                                    : Colors.white),
                                        shape: const StadiumBorder(),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 8),
                                      ),
                                      child: Text(
                                        widget.actionText,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ),

                                  // Account details
                                  if (widget.showAccountDetails &&
                                      widget.accountNumber != null)
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8),
                                                child: Text(
                                                  "VFD",
                                                  style: TextStyle(
                                                    color: widget.textColor
                                                        .withOpacity(0.7),
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8),
                                                child: Text(
                                                  widget.accountNumber ?? '',
                                                  style: TextStyle(
                                                    color: widget.textColor,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Material(
                                            type: MaterialType.transparency,
                                            child: InkWell(
                                              onTap: _copyAccountNumber,
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              child: const Padding(
                                                padding: EdgeInsets.all(4),
                                                child: Icon(
                                                  Icons.copy,
                                                  color: Color(0xFF054B99),
                                                  size: 18,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _assemblyController.dispose();
    _contentController.dispose();
    super.dispose();
  }
}
