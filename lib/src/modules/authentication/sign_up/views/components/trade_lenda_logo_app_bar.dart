import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "package:flutter/material.dart";

class TradeLendaLogoAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const TradeLendaLogoAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: AppSvgImage(AppAssets.fullLogo),
      centerTitle: true,
      automaticallyImplyLeading: false,
      toolbarHeight: 120,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(120);
}
