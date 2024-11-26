import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";

class TradeLendaLogoAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const TradeLendaLogoAppBar(
    this.heroTag, {
    super.key,
    this.width,
    this.height,
  });

  final String heroTag;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Hero(
        tag: heroTag,
        child: AppSvgImage(
          AppAssets.fullLogo,
          width: width,
          height: height,
        ),
      ),
      centerTitle: true,
      automaticallyImplyLeading: false,
      toolbarHeight: 120,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(120);
}
