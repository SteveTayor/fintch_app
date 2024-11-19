import "dart:io";

import "package:flutter/material.dart";
import "package:transparent_image/transparent_image.dart";

class AppFileImage extends StatelessWidget {
  const AppFileImage(
    this.path, {
    this.fit,
    super.key,
    this.height,
  });

  final String path;
  final BoxFit? fit;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return FadeInImage(
      fit: fit,
      height: height,
      placeholder: MemoryImage(kTransparentImage),
      image: FileImage(File(path)),
    );
  }
}
