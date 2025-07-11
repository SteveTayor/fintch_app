// import "package:flutter/material.dart";

// import "../../../../../reuseable/components/app_svg_image.dart";
// import "../../state/bill_model.dart";

// class ServiceProviderCard extends StatelessWidget {
//   final BillProvider provider;
//   final bool isSelected;
//   final VoidCallback? onTap;
//   final IconData? statusIcon;
//   final Color? statusColor;

//   const ServiceProviderCard({
//     super.key,
//     required this.provider,
//     this.isSelected = false,
//     this.onTap,
//     this.statusIcon,
//     this.statusColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: provider.isActive ? onTap : null,
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           border: Border.all(
//             color: isSelected ? Colors.blue : Colors.grey.shade300,
//             width: isSelected ? 2 : 1,
//           ),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 AppSvgImage(
//                   provider.logoPath,
//                   width: 40,
//                   height: 40,
//                 ),
//                 if (statusIcon != null)
//                   Positioned(
//                     top: 0,
//                     right: 0,
//                     child: Container(
//                       width: 16,
//                       height: 16,
//                       decoration: BoxDecoration(
//                         color: statusColor ?? Colors.red,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         statusIcon,
//                         color: Colors.white,
//                         size: 10,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               provider.name,
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//                 color: provider.isActive ? Colors.black : Colors.grey,
//               ),
//               textAlign: TextAlign.center,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
