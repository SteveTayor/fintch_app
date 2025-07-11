import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_asset_image.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../reset_password/views/reset_password_screen.dart";
import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";
import "../provider/forgot_password_provider.dart";
import "components/forgot_password_layout.dart";

class ForgotPasswordScreen extends ConsumerWidget {
  static const routeName = "/forgot_password";

  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(forgotPasswordProvider);

    return AppScaffold(
      appBar: const TradeLendaLogoAppBar(
        leading: AppBarBackButton(),
      ),
      body: Form(
        key: provider.formKey,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ForgotPasswordLayout(),
        ),
      ),
    );
  }
}

// class ForgotPasswordScreen extends StatelessWidget {
//   static const routeName = "/forgot_password";
//   const ForgotPasswordScreen({super.key});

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
//             Center(child: AppAssetImage(AppAssets.lockedPadlock)),
//             Padding(
//               padding: const EdgeInsets.only(top: 32),
//               child: Text(
//                 "Forgot Password?",
//                 textAlign: TextAlign.center,
//                 style: context.textTheme.headlineLarge
//                     ?.copyWith(fontWeight: FontWeight.bold),
//               ),
//             ),
//             const Padding(
//               padding: EdgeInsets.symmetric(vertical: 8),
//               child: Text(
//                 "Please enter your email address to recieve a password "
//                 "reset link",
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
//                 label: "Email address",
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(top: 32),
//               child: AppElevatedButton(
//                 text: "Submit",
//                 onPressed: () =>
//                     navigator.pushNamed(ResetPasswordScreen.routeName),
//                 shape: const StadiumBorder(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
