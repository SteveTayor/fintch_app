// import "package:flutter/material.dart";
// import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
// import "../../../../../reuseable/utils/extensions/context_extension.dart";

// class PermissionDialog extends StatelessWidget {
//   final VoidCallback onAllowWhileUsing;
//   final VoidCallback onAllowLimitedAccess;
//   final VoidCallback onDontAllow;

//   const PermissionDialog({
//     super.key,
//     required this.onAllowWhileUsing,
//     required this.onAllowLimitedAccess,
//     required this.onDontAllow,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         spacing: 12,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const SizedBox(height: 16),
//           Padding(
//             padding: const EdgeInsets.only(
//               bottom: 8,
//               right: 16,
//               left: 16,
//             ),
//             child: Text(
//               "Allow Trade Lenda to take pictures and record video?",
//               textAlign: TextAlign.center,
//               style: context.textTheme.bodyLarge
//                   ?.copyWith(fontWeight: FontWeight.w700),
//             ),
//           ),
//           const SizedBox(height: 8),
//           AppElevatedButton(
//             text: "While Using This App",
//             isEnabled: true,
//             onPressed: onAllowWhileUsing,
//           ),
//           AppElevatedButton(
//             text: "Only This Time",
//             isEnabled: true,
//             onPressed: onAllowLimitedAccess,
//           ),
//           AppElevatedButton(
//             text: "Don't Allow",
//             isEnabled: true,
//             onPressed: onDontAllow,
//           ),
//         ],
//       ),
//     );
//   }
// }
