import "package:flutter/material.dart";

import "../buttons/app_text_button.dart";

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.explanation,
    this.onRefresh,
    this.image,
    super.key,
  });

  final Widget? image;
  final String explanation;
  final void Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: AppConstant.onBuddyStateHeight + 90,
      child: SingleChildScrollView(
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (image != null) image!,
              Padding(
                padding: const EdgeInsets.only(top: 16, left: 16),
                child: Text(
                  explanation,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.black54,
                      ),
                ),
              ),
              AppTextButton(text: "Refresh", onPressed: onRefresh!),
            ],
          ),
        ),
      ),
    );
  }
}
