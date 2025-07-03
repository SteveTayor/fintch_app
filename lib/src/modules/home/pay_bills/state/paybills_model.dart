import "package:flutter_riverpod/flutter_riverpod.dart";

import "../views/pay_bills_screen.dart";
import "bill_model.dart";

final billProvidersProvider = Provider<List<BillProvider>>((ref) {
  return [
    // Airtime providers
    const BillProvider(
      id: 'mtn',
      name: 'MTN Nigeria',
      logoPath: 'assets/icons/mtn.svg',
      type: BillType.airtime,
    ),
    const BillProvider(
      id: 'glo',
      name: 'Glo Nigeria',
      logoPath: 'assets/icons/glo.svg',
      type: BillType.airtime,
    ),
    const BillProvider(
      id: 'airtel',
      name: 'Airtel Nigeria',
      logoPath: 'assets/icons/airtel.svg',
      type: BillType.airtime,
    ),
    const BillProvider(
      id: 'etisalat',
      name: 'Etisalat Nigeria',
      logoPath: 'assets/icons/etisalat.svg',
      type: BillType.airtime,
    ),

    // Data providers
    const BillProvider(
      id: 'mtn_data',
      name: 'MTN Data',
      logoPath: 'assets/icons/mtn.svg',
      type: BillType.data,
    ),
    const BillProvider(
      id: 'glo_data',
      name: 'Glo Data',
      logoPath: 'assets/icons/glo.svg',
      type: BillType.data,
    ),

    // Electricity providers
    const BillProvider(
      id: 'eko_electric',
      name: 'Eko Electric',
      logoPath: 'assets/icons/eko_electric.svg',
      type: BillType.electricity,
      isActive: false,
    ),
    const BillProvider(
      id: 'ikeja_electric',
      name: 'Ikeja Electric',
      logoPath: 'assets/icons/ikeja_electric.svg',
      type: BillType.electricity,
    ),

    // Cable TV providers
    const BillProvider(
      id: 'gotv',
      name: 'GOtv',
      logoPath: 'assets/icons/gotv.svg',
      type: BillType.cableTV,
    ),
    const BillProvider(
      id: 'dstv',
      name: 'DStv',
      logoPath: 'assets/icons/dstv.svg',
      type: BillType.cableTV,
    ),
  ];
});
