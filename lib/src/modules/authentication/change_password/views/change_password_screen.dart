import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../provider/change_password_provider.dart";
import "component/change_password_button.dart";
import "component/confirm_password_field.dart";
import "component/current_password_field.dart";
import "component/new_password_field.dart";

// class ChangePasswordScreen extends ConsumerStatefulWidget {
//   const ChangePasswordScreen({super.key});
//   @override
//   ConsumerState<ConsumerStatefulWidget> createState() =>
//       _ChangePasswordScreenState();
// }

// class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return InactivityWrapper(
//       child: AppScaffold(
//         appBar: AppBar(
//           leading: const AppBarBackButton(),
//           title: const AppBarText("CHANGE PASSWORD"),
//           centerTitle: true,
//           backgroundColor: AppColors.white,
//           elevation: 0,
//         ),
//         backgroundColor: Colors.grey.shade50,
//         body: ListView(
//           padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
//           children: const [
//             // Add your form fields here
//             CurrentPasswordField(),
//             NewPasswordField(),
//             ConfirmNewPasswordField(),
//             SizedBox(height: 40),
//             ChangePasswordButton(),
//           ],
//         ),
//       ),
//     );
//   }
// }

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = ref.read(changePasswordProvider);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("CHANGE PASSWORD"),
          centerTitle: true,
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        backgroundColor: Colors.grey.shade50,
        body: Form(
          key: provider.formKey,
          child: ListView(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
            children: const [
              CurrentPasswordField(),
              NewPasswordField(),
              ConfirmNewPasswordField(),
              SizedBox(height: 40),
              ChangePasswordButton(),
            ],
          ),
        ),
      ),
    );
  }
}
