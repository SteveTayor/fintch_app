import "dart:math";

import "package:flutter/material.dart";

import "../../../../../configs/theme/app_colors.dart";

class DashboardTransactionHistoryCard extends StatelessWidget {
  const DashboardTransactionHistoryCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Transaction History"),
            TextButton(onPressed: () {}, child: const Text("See all >")),
          ],
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 1),
                blurRadius: 4,
                color: AppColors.black.withOpacity(.2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blueGrey,
                    child: CircleAvatar(
                      backgroundColor: Colors.red,
                      radius: 20,
                      child: Transform.rotate(
                        angle: (pi * .25),
                        child: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("NIP TRANSFER"),
                      Text("2024-01-04 : 10:29:38AM"),
                    ],
                  ),
                ],
              ),
              const Text(
                "-₦15,000.00 >",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
