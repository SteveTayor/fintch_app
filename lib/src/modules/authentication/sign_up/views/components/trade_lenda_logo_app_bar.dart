import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";

class TradeLendaLogoAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const TradeLendaLogoAppBar({
    super.key,
    this.heroTag = "logo",
    this.width,
    this.height,
    this.leading,
  });

  final String heroTag;
  final double? width;
  final double? height;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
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
