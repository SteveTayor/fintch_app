import "package:flutter/material.dart";

import "../../../../../reuseable/components/app_svg_image.dart";

class NavDest extends NavigationDestination {
  NavDest({
    required String icon,
    required super.label,
    super.key,
  }) : super(
          icon: AppSvgImage(icon),
          selectedIcon: AppSvgImage(
            icon,
            color: const Color(0xFF054B99),
          ),
        );
}
