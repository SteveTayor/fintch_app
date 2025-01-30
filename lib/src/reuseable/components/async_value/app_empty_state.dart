import "package:flutter/material.dart";

import "../buttons/app_text_button.dart";

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.explanation,
    required this.onRefresh,
    super.key,
  });

  final String explanation;
  final void Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: AppConstant.onBuddyStateHeight + 90,
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // AppSvgImage(
            //   AppAssets.empty,
            //   // height: AppConstant.onBuddyStateHeight,
            // ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                explanation,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                    ),
              ),
            ),
            AppTextButton(text: "Refresh", onPressed: onRefresh),
          ],
        ),
      ),
    );
  }
}
