import "package:flutter/material.dart";
import "package:transparent_image/transparent_image.dart";

class AppAssetImage extends StatelessWidget {
  const AppAssetImage(
    this.assetPath, {
    this.fit,
    super.key,
    this.width,
    this.height,
  });

  final String assetPath;
  final BoxFit? fit;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return FadeInImage(
      fit: fit,
      placeholder: MemoryImage(kTransparentImage),
      image: AssetImage(assetPath),
      width: width,
      height: height,
    );
  }
}
