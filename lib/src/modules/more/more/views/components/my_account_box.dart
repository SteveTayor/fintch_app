import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/curved_box.dart";

class MyAccountBox extends StatelessWidget {
  const MyAccountBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CurvedBox(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: AppSvgImage(
                AppAssets.profileIcon,
                width: 50,
                height: 50,
              ),
            ),
            const Text(
              "My Account",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Text(
                "Referral code: BENRDB",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Text("v 3.0.7"),
          ],
        ),
      ),
    );
  }
}
