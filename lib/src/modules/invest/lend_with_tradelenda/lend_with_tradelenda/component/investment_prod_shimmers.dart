import "package:flutter/material.dart";
import "package:shimmer/shimmer.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class InvestmentRecommendedProductSkeleton extends StatelessWidget {
  const InvestmentRecommendedProductSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    // match the padding & border radius of your real item
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFDBD9E9)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // icon placeholder
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 12),
              // text placeholders
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: context.width * 0.3,
                      height: 16,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: context.width * 0.2,
                      height: 12,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
              // amount placeholder
              Container(
                width: 50,
                height: 16,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
