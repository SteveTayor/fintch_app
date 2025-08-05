// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import "../../../../configs/route_config.dart";
// import '../../../../reuseable/components/loading/show_loading.dart';
// import '../../../../reuseable/utils/exceptions/trade_lenda_exception.dart';
// import '../../../../reuseable/utils/show_error.dart';
// import "../../../../reuseable/utils/show_text.dart";
// import '../../../../services/api/api_service.dart';

// final changePasswordProvider = ChangeNotifierProvider(
//   (ref) => ChangePasswordProvider(ref.read(apiServiceProvider)),
// );

// class ChangePasswordProvider extends ChangeNotifier {
//   final ApiService _service;

//   ChangePasswordProvider(this._service) {
//     currentPasswordCtrl.addListener(_onTextChanged);
//     newPasswordCtrl.addListener(_onTextChanged);
//     confirmPasswordCtrl.addListener(_onTextChanged);
//   }

//   final formKey = GlobalKey<FormState>();

//   final currentPasswordCtrl = TextEditingController();
//   final newPasswordCtrl = TextEditingController();
//   final confirmPasswordCtrl = TextEditingController();

//   bool get isEnabled {
//     return currentPasswordCtrl.text.isNotEmpty &&
//         newPasswordCtrl.text.isNotEmpty &&
//         confirmPasswordCtrl.text.isNotEmpty &&
//         newPasswordCtrl.text == confirmPasswordCtrl.text;
//   }

//   void _onTextChanged() {
//     notifyListeners();
//   }

//   Future<void> onChangePassword(BuildContext context) async {
//     if (!(formKey.currentState?.validate() ?? false)) return;

//     if (newPasswordCtrl.text != confirmPasswordCtrl.text) {
//       showError("Passwords do not match");
//       return;
//     }

//     try {
//       showLoading("Changing password...");
//       final res = await _service.changePassword(
//         ChangePasswordRequest(
//           oldPassword: currentPasswordCtrl.text.trim(),
//           newPassword: newPasswordCtrl.text.trim(),
//         ),
//       );

//       if (res.error) throw TradeLendaException(res.message ?? "Change failed");

//       cancelLoading();
//       showText("Password successfully changed!");
//       navigator.pop(); // Or show success dialog/snack
//     } catch (e) {
//       cancelLoading();
//       showError(e);
//     }
//   }

//   @override
//   void dispose() {
//     currentPasswordCtrl.removeListener(_onTextChanged);
//     newPasswordCtrl.removeListener(_onTextChanged);
//     confirmPasswordCtrl.removeListener(_onTextChanged);
//     currentPasswordCtrl.dispose();
//     newPasswordCtrl.dispose();
//     confirmPasswordCtrl.dispose();
//     super.dispose();
//   }
// }
