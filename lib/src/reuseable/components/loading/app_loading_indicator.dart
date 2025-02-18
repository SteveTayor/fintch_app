// ignore_for_file: unused_element

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:loading_progress_indicator/loading_progress_indicator.dart";
import "package:loading_progress_indicator/progress_indicator/ball_spin_fade_loader_progress_indicator.dart";

import "../../../configs/theme/app_colors.dart";
import "../../utils/extensions/context_extension.dart";

class AppLoadingIndicator extends ConsumerWidget {
  final Color? color;
  final double? size;
  final String? text;

  const AppLoadingIndicator({
    super.key,
    this.color,
    this.size,
    this.text,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color ?? AppColors.white.withValues(alpha: .8),
            ),
            child: const Padding(
              padding: EdgeInsets.all(10),
              child: _AppCustomSpinner(),
            ),
          ),
          if (text != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                text!,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _AppCustomSpinner extends StatelessWidget {
  final Color? loaderColor;
  final double? size;
  final BoxShape shape;

  const _AppCustomSpinner({
    super.key,
    this.loaderColor,
    this.size,
    this.shape = BoxShape.circle,
  });

  @override
  Widget build(BuildContext context) {
    return LoadingProgressIndicator(
      size: size ?? 24,
      indicator: BallSpinFadeLoaderProgressIndicator(),
      color: Theme.of(context).progressIndicatorTheme.circularTrackColor ??
          AppColors.blue,
    );
  }
}
