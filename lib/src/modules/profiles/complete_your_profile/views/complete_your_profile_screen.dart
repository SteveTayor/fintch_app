import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/utils/extensions/context.dart";
import "../../personal_info/views/personal_info_screen.dart";
import "components/profile_action_card.dart";

class CompleteYourProfileScreen extends StatelessWidget {
  static const routeName = "/complete_your_profile";
  const CompleteYourProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      bottomNavigationBar: const BottomNavForButtons(
        child: AppElevatedButton(
          text: "Go To Dashboard",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ListView(
          children: [
            AppSvgImage(AppAssets.profileIcon),
            Padding(
              padding: const EdgeInsets.only(top: 24, bottom: 8),
              child: Text(
                "Complete your profile",
                textAlign: TextAlign.center,
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 24),
              child: Text(
                "The Securities and Exchange Commission requires that we "
                "collect and  verify the details below",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF4E4B66),
                ),
              ),
            ),
            ProfileActionCard(
              text: "Personal Info",
              onTap: () => navigator.pushNamed(PersonalInfoScreen.routeName),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: ProfileActionCard(
                text: "Next of kin Info",
              ),
            ),
            const ProfileActionCard(
              text: "Bank Info",
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: ProfileActionCard(
                text: "Add Documents",
                statusText: "(0/4) Pending",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
