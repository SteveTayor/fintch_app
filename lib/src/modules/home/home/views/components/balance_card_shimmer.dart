import 'package:flutter/material.dart';

class BalanceCardShimmer extends StatefulWidget {
  const BalanceCardShimmer({super.key});

  @override
  State<BalanceCardShimmer> createState() => _BalanceCardShimmerState();
}

class _BalanceCardShimmerState extends State<BalanceCardShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final balanceCardWidth = screenWidth * 0.8;
    final balanceCardHeight = screenHeight * 0.25;

    return SizedBox(
      height: screenHeight * 0.29,
      child: PageView(
        children: [
          // Wallet Balance Shimmer
          // _buildShimmerCard(
          //   balanceCardWidth,
          //   balanceCardHeight,
          //   backgroundColor: const Color(0xFFF7F7FC),
          //   hasGradient: false,
          //   showAccountDetails: true,
          // ),
          // // Loan Balance Shimmer
          // _buildShimmerCard(
          //   balanceCardWidth,
          //   balanceCardHeight,
          //   backgroundColor: Colors.transparent,
          //   hasGradient: true,
          //   showAccountDetails: false,
          // ),
          // Investment Balance Shimmer
          _buildShimmerCard(
            balanceCardWidth,
            balanceCardHeight,
            backgroundColor: const Color(0xFF06A77D),
            hasGradient: false,
            showAccountDetails: false,
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerCard(
    double width,
    double height, {
    required Color backgroundColor,
    required bool hasGradient,
    required bool showAccountDetails,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: const Color(0xFFD9DBE9)),
          borderRadius: BorderRadius.circular(20),
          gradient: !hasGradient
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
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Stack(
              children: [
                // Shimmer overlay
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Transform.translate(
                      offset: Offset(_animation.value * width, 0),
                      child: Container(
                        width: width * 0.5,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.white.withOpacity(0.0),
                              Colors.white.withOpacity(0.3),
                              Colors.white.withOpacity(0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Content shimmer
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Top row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Icon shimmer
                                _buildShimmerBox(24, 24, borderRadius: 4),
                                const SizedBox(width: 12),
                                // Title shimmer
                                _buildShimmerBox(100, 14, borderRadius: 4),
                                const SizedBox(width: 8),
                                // Eye icon shimmer
                                _buildShimmerBox(18, 18, borderRadius: 9),
                              ],
                            ),
                          ),
                          // History button shimmer
                          _buildShimmerBox(80, 14, borderRadius: 4),
                        ],
                      ),
                      // Amount shimmer
                      Align(
                        alignment: Alignment.centerLeft,
                        child: _buildShimmerBox(150, 32, borderRadius: 4),
                      ),
                      // Bottom row
                      SizedBox(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Action button shimmer
                            _buildShimmerBox(100, 32, borderRadius: 16),
                            // Account details shimmer (only for wallet)
                            if (showAccountDetails)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      _buildShimmerBox(30, 12, borderRadius: 2),
                                      const SizedBox(height: 4),
                                      _buildShimmerBox(80, 12, borderRadius: 2),
                                    ],
                                  ),
                                  const SizedBox(width: 8),
                                  _buildShimmerBox(20, 20, borderRadius: 4),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Glass-like "Pull to Refresh" text in center
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      'Pull to refresh',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildShimmerBox(
    double width,
    double height, {
    double borderRadius = 0,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}
