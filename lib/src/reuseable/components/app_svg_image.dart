import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";

class AppSvgImage extends StatelessWidget {
  const AppSvgImage(
    this.assetPath, {
    super.key,
    this.color,
    this.width,
    this.height,
  });

  final String assetPath;
  final Color? color;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      width: width,
      height: height,
      colorFilter:
          color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}
