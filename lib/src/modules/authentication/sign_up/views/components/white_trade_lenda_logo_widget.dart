import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";

class TradeLendaLogoAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const TradeLendaLogoAppBar({
    super.key,
    this.heroTag = "logo",
    // this.width,
    // this.height,
    this.leading,
    this.toolBarHeight,
  });

  final String heroTag;
  // final double? width;
  // final double? height;
  final double? toolBarHeight;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      title: Hero(
        tag: heroTag,
        child: AppSvgImage(
          AppAssets.whiteTradelendaFullLogo,
          width: context.width * .045,
          height: context.height * .045,
        ),
      ),
      centerTitle: true,
      automaticallyImplyLeading: false,
      toolbarHeight: toolBarHeight ?? 80,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
