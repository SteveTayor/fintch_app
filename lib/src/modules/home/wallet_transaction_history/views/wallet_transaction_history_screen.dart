import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/transaction_history_tile.dart";
import "../provider/wallet_transaction_provider.dart";
import "components/wallet_history_list.dart";
import "components/wallet_transaction_history_appbar.dart";

class WalletTransactionHistoryScreen extends ConsumerStatefulWidget {
  static const routeName = "/wallet_transaction_history";
  const WalletTransactionHistoryScreen({super.key});

  @override
  ConsumerState<WalletTransactionHistoryScreen> createState() =>
      _WalletTransactionHistoryScreenState();
}

class _WalletTransactionHistoryScreenState
    extends ConsumerState<WalletTransactionHistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(transactionHistoryProvider).loadTransactions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: WalletHistoryAppBar(),
      body: WalletHistoryList(),
    );
  }
}

// class WalletTransactionHistoryScreen extends StatelessWidget {
//   static const routeName = "/wallet_transaction_history";
//   const WalletTransactionHistoryScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(

//       appBar: AppBar(
//         leading: const AppBarBackButton(),
//         centerTitle: true,
//         title: const Text(
//           "Transactions History",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(100),
//           child: Column(
//             children: [
//               const Divider(),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: AppTextField(
//                         contentPadding: const EdgeInsets.all(2),
//                         hintText: "Search by transaction type",
//                         filled: true,
//                         fillColor:
//                             const Color(0xFFD9DBE9).withValues(alpha: .5),
//                         prefixIcon: const Icon(Icons.search),
//                       ),
//                     ),
//                     IconButton(
//                       onPressed: () {},
//                       icon: const Icon(Icons.filter_alt_outlined),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: IconButton(
//               onPressed: () {},
//               icon: AppSvgImage(
//                 AppAssets.supportIcon,
//                 color: AppColors.black,
//               ),
//             ),
//           ),
//         ],
//       ),

//       body: ListView(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         children: const [
//           Padding(
//             padding: EdgeInsets.only(top: 16),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: false,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: false,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: false,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: TransactionHistoryTile(
//               isCredit: true,
//               title: "NIP TRANSFER",
//               subTitle: "2024-01-04 : 10:29:38AM",
//               addShadow: false,
//             ),
//           ),
//           SizedBox(height: 50),
//         ],
//       ),
//     );
//   }
// }
