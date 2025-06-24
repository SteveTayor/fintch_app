import "dart:math";

import "package:flutter/material.dart";

import "../../configs/theme/app_colors.dart";
import "../utils/extensions/context_extension.dart";

class TransactionHistoryTile extends StatelessWidget {
  final bool isCredit;
  final String title;
  final String subTitle;
  final bool addShadow;
  final String amount;
  final VoidCallback? onTap;

  const TransactionHistoryTile({
    required this.isCredit,
    required this.title,
    required this.subTitle,
    required this.addShadow,
    required this.amount,
    this.onTap,
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withValues(alpha: .2)),
          boxShadow: !addShadow
              ? null
              : [
                  BoxShadow(
                    offset: const Offset(0, 1),
                    blurRadius: 4,
                    color: AppColors.black.withValues(alpha: .2),
                  ),
                ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundColor: const Color(0xFFF7F7FC),
                      child: CircleAvatar(
                        backgroundColor: isCredit
                            ? const Color(0xFF06A77D)
                            : const Color(0xFFED2E39).withValues(alpha: .88),
                        radius: 20,
                        child: Transform.rotate(
                          angle: isCredit ? -(pi * .75) : (pi * .25),
                          child: const Icon(
                            Icons.arrow_back,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.textTheme.bodyLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        subTitle,
                        style: context.textTheme.bodySmall?.copyWith(
                            // fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              Text(
                '${isCredit ? '+' : '-'}₦${amount} >',
                style: TextStyle(
                  color: isCredit ? const Color(0xFF06A77D) : Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
