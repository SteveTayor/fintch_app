import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/curved_box.dart";
import "../../../../home/home/providers/home_provider.dart";

class MyAccountBox extends ConsumerWidget {
  const MyAccountBox({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(homeProvider);
    final user = provider.userProfile;

    if (user == null) return const SizedBox(); // or a loading indicator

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
            Text(
              '${user.firstName} ${user.lastName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                "Referral code: ${user.personalReferalCode}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Text("v 3.18.0"),
          ],
        ),
      ),
    );
  }
}
