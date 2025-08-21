import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";
import "../provider/reset_password_provider.dart";
import "components/reset_password_layout.dart";

class ResetPasswordScreen extends ConsumerWidget {
  static const routeName = "/reset_password";
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(resetPasswordProvider);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: const TradeLendaLogoAppBar(
          leading: AppBarBackButton(),
        ),
        body: Form(
          key: provider.formKey,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: ResetPasswordLayout(),
          ),
        ),
      ),
    );
  }
}

// class ResetPasswordScreen extends StatelessWidget {
//   static const routeName = "/reset_password";
//   const ResetPasswordScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return AppScaffold(
//       appBar: const TradeLendaLogoAppBar(
//         // width: context.width * .045,
//         // height: context.height * .045,
//         leading: AppBarBackButton(),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: ListView(
//           children: [
//             Center(child: AppAssetImage(AppAssets.unloackedPadloc)),
//             Padding(
//               padding: const EdgeInsets.only(top: 32),
//               child: Text(
//                 "Reset Password",
//                 textAlign: TextAlign.center,
//                 style: context.textTheme.headlineLarge
//                     ?.copyWith(fontWeight: FontWeight.bold),
//               ),
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(vertical: 8),
//               child: Text(
//                 "Setup your new password",
//                 textAlign: TextAlign.center,
//               ),
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 7),
//               child: Divider(),
//             ),
//             const Padding(
//               padding: EdgeInsets.only(top: 16),
//               child: AppTextField(
//                 label: "Password",
//                 obscureText: true,
//               ),
//             ),
//             const Padding(
//               padding: EdgeInsets.only(top: 16),
//               child: AppTextField(
//                 label: "Confirm Password",
//                 obscureText: true,
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 32),
//               child: AppElevatedButton(
//                 text: "Save Changes",
//                 onPressed: () {},
//                 shape: const StadiumBorder(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
