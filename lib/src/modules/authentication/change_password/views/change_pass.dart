// import "package:flutter/material.dart";
// import "package:flutter_riverpod/flutter_riverpod.dart";

// import "../../../../configs/theme/app_colors.dart";
// import "../../../../reuseable/components/app_bar_text.dart";
// import "../../../../reuseable/components/app_scaffold.dart";
// import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
// import "../../../../reuseable/components/inactivity_wrapper.dart";
// import "../../forgot_password/provider/forgot_password_provider.dart";
// import "../../sign_up/views/components/trade_lenda_logo_app_bar.dart";

// class ChangePasswordView extends ConsumerWidget {
//   static const routeName = "/forgot_password";

//   const ChangePasswordView({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final provider = ref.read(forgotPasswordProvider);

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
//         body: Form(
//           key: provider.formKey,
//           child: const Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16),
//             child: ChangePasswordViewLayout(),
//           ),
//         ),
//       ),
//     );
//   }
// }
