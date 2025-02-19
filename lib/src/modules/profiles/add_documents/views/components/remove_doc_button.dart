import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";

class RemoveDocButton extends StatelessWidget {
  const RemoveDocButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: ListTile(
          leading: SizedBox.square(
            dimension: 32,
            child: AppSvgImage(AppAssets.fileIcon),
          ),
          title: Text(label),
          trailing: Material(
            type: MaterialType.transparency,
            shape: const CircleBorder(),
            child: InkWell(
              radius: 32,
              borderRadius: BorderRadius.circular(50),
              onTap: onPressed,
              child: SizedBox.square(
                dimension: 32,
                child: AppSvgImage(
                  AppAssets.closeCircleIcon,
                  color: Colors.red,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
