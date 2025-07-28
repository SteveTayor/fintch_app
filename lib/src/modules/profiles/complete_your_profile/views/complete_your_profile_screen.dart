import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../providers/complete_profile_provider.dart";
import "components/profile_action_card.dart";

class CompleteYourProfileScreen extends ConsumerWidget {
  static const routeName = "/complete_your_profile";
  const CompleteYourProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gs = ref.watch(globalProvider);
    final gp = ref.read(globalProvider.notifier);
    final provider = ref.read(completeProfileProvider);

    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
        ),
        // bottomNavigationBar: const BottomNavForButtons(
        //   child: AppElevatedButton(
        //     text: "Go To Dashboard",
        //     // onPressed: () => navigator.pushNamed(DashboardScreen.routeName),
        //   ),
        // ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Consumer(
            builder: (context, ref, _) {
              final gs = ref.watch(globalProvider);
              final gp = ref.read(globalProvider.notifier);
              final provider = ref.read(completeProfileProvider);

              final profile = gs.profileDetails.valueOrNull;
              final loanDetails = gs.loanProfileDetails.valueOrNull;

              if (gs.profileDetails.isLoading ||
                  gs.loanProfileDetails.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (gs.profileDetails.hasError) {
                return AppEmptyState(
                  explanation: "Couldn't load profile.",
                  onRefresh: () async {
                    await gp.getProfileDetails();
                    await gp.getLoanDetails();
                  },
                );
              }

              return ListView(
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
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: ProfileActionCard(
                      text: "Personal Details",
                      isCompleted: true,
                      onTap: provider.onPersonalDetails,
                    ),
                  ),
                  ProfileActionCard(
                    text: "Business Details",
                    isCompleted: loanDetails?.organizationDetails != null,
                    onTap: provider.onBusinessDetails,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: ProfileActionCard(
                      text: "Next of Kin",
                      isCompleted: loanDetails?.nextOfKinDetails != null,
                      onTap: provider.onNextOfKin,
                    ),
                  ),
                  ProfileActionCard(
                    text: "Bank Details",
                    isCompleted: loanDetails?.bankDetails != null,
                    onTap: provider.onBankDetails,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: ProfileActionCard(
                      text: "Add Documents",
                      isCompleted: loanDetails?.loanDocumentDetails != null,
                      onTap: provider.onDocumentDetails,
                    ),
                  ),
                ],
              );
            },
          ),

          // AppFutureBuilder(
          //   state: gs.profileDetails,
          //   loading: const Center(child: CircularProgressIndicator()),
          //   onRefreshOrTryAgain: gp.getLoanDetails,
          //   empty: AppEmptyState(
          //     explanation: "This is not supposed to happen",
          //     onRefresh: gp.getLoanDetails,
          //   ),
          //   onData: (loanDetails) =>
          // ListView(
          //     children: [
          //       AppSvgImage(AppAssets.profileIcon),
          //       Padding(
          //         padding: const EdgeInsets.only(top: 24, bottom: 8),
          //         child: Text(
          //           "Complete your profile",
          //           textAlign: TextAlign.center,
          //           style: context.textTheme.headlineMedium?.copyWith(
          //             fontWeight: FontWeight.bold,
          //           ),
          //         ),
          //       ),
          //       const Padding(
          //         padding: EdgeInsets.only(bottom: 24),
          //         child: Text(
          //           "The Securities and Exchange Commission requires that we "
          //           "collect and  verify the details below",
          //           textAlign: TextAlign.center,
          //           style: TextStyle(
          //             color: Color(0xFF4E4B66),
          //           ),
          //         ),
          //       ),
          //       Padding(
          //         padding: const EdgeInsets.symmetric(vertical: 16),
          //         child: ProfileActionCard(
          //           text: "Personal Details",
          //           isCompleted: true,
          //           onTap: provider.onPersonalDetails,
          //         ),
          //       ),
          //       ProfileActionCard(
          //         text: "Business Details",
          //         isCompleted: loanDetails?.organizationDetails != null,
          //         onTap: provider.onBusinessDetails,
          //       ),
          //       Padding(
          //         padding: const EdgeInsets.symmetric(vertical: 16),
          //         child: ProfileActionCard(
          //           text: "Next of Kin",
          //           isCompleted: loanDetails?.nextOfKinDetails != null,
          //           onTap: provider.onNextOfKin,
          //         ),
          //       ),
          //       ProfileActionCard(
          //         text: "Bank Details",
          //         isCompleted: loanDetails?.bankDetails != null,
          //         onTap: provider.onBankDetails,
          //       ),
          //       Padding(
          //         padding: const EdgeInsets.symmetric(vertical: 16),
          //         child: ProfileActionCard(
          //           text: "Add Documents",
          //           isCompleted: loanDetails?.loanDocumentDetails != null,
          //           onTap: provider.onDocumentDetails,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ),
      ),
    );
  }
}
