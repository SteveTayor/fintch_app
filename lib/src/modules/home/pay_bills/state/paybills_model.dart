// import "package:flutter_riverpod/flutter_riverpod.dart";

// import "../../../../configs/app_assets.dart";
// import "../views/pay_bills_screen.dart";
// import "bill_model.dart";

// final billProvidersProvider = Provider<List<BillProvider>>((ref) {
//   return [
//     // Airtime providers
//     BillProvider(
//       id: 'mtn',
//       name: 'MTN Nigeria',
//       logoPath: AppAssets.mtn,
//       type: BillType.airtime,
//       description: 'Airtime top-up for MTN Nigeria',
//     ),
//     BillProvider(
//       id: 'glo',
//       name: 'Glo Nigeria',
//       logoPath: AppAssets.glo,
//       type: BillType.airtime,
//       description: 'Airtime top-up for Glo Nigeria',
//     ),
//     BillProvider(
//       id: 'airtel',
//       name: 'Airtel Nigeria',
//       logoPath: AppAssets.airtel,
//       type: BillType.airtime,
//       description: 'Airtime top-up for Airtel Nigeria',
//     ),
//     BillProvider(
//       id: 'etisalat',
//       name: 'Etisalat Nigeria',
//       logoPath: AppAssets.a9mobile,
//       type: BillType.airtime,
//       description: 'Airtime top-up for 9mobile Nigeria',
//     ),

//     // Data providers
//     BillProvider(
//       id: 'mtn_data',
//       name: 'MTN Data',
//       logoPath: AppAssets.mtn,
//       type: BillType.data,
//       description: 'Data plan for MTN Nigeria',
//     ),
//     BillProvider(
//       id: 'glo_data',
//       name: 'Glo Data',
//       logoPath: AppAssets.glo,
//       type: BillType.data,
//       description: 'Data plan for Glo Nigeria',
//     ),

//     // Electricity providers
//     BillProvider(
//       id: 'eko_electric',
//       name: 'Eko Electric',
//       logoPath: AppAssets.postpaid,
//       type: BillType.electricity,
//       isPrepaid: false,
//       description: 'Electricity bill payment for Eko Electric',
//     ),
//     BillProvider(
//       id: 'ikeja_electric',
//       name: 'Ikeja Electric',
//       logoPath: AppAssets.prepaid,
//       type: BillType.electricity,
//       description: 'Electricity bill payment for Ikeja Electric',
//       isPrepaid: true,
//     ),

//     // Cable TV providers
//     BillProvider(
//       id: 'gotv',
//       name: 'GOtv',
//       logoPath: AppAssets.gotv,
//       type: BillType.cableTV,
//       description: 'Cable TV subscription for GOtv',
//     ),
//     BillProvider(
//       id: 'dstv',
//       name: 'DStv',
//       logoPath: AppAssets.dstv,
//       type: BillType.cableTV,
//       description: 'Cable TV subscription for DStv',
//     ),
//   ];
// });
