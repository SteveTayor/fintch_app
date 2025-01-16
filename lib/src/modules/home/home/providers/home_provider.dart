import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/get_wallet_response.dart";
import "../../../../services/api/models/profile/get_profile_response.dart";
import "../models/quick_button_model.dart";

final homeProvider = ChangeNotifierProvider((ref) => HomeProvider());

class HomeProvider extends ChangeNotifier {
  HomeProvider() {
    pageController.addListener(_listenToPageEvents);
  }
  int currentIndex = 0;

  late GetProfileResponse userProfile;
  late GetBusinessProfileResponse businessProfile;
  late GetWalletResponse wallet;

  final pageController = PageController();

  void _listenToPageEvents() {
    currentIndex = pageController.page?.round() ?? 0;
    notifyListeners();
  }

  List<QuickButtonModel> buttons = [
    QuickButtonModel(
      color: const Color(0xFFD9D9D9),
      text: "Fund Wallet",
      icon: AppAssets.fundWalletIcon,
      iconColor: const Color(0xFF054B99),
    ),
    QuickButtonModel(
      color: const Color(0xFFFCE1AF),
      text: "Make Transfer",
      icon: AppAssets.transferIcon,
      iconColor: const Color(0xFFEA8D18),
    ),
    QuickButtonModel(
      color: const Color(0xFF85FBBD),
      text: "Bill Payment",
      icon: AppAssets.billPaymentIcon,
      iconColor: const Color(0xFF06A77D),
    ),
    //
    QuickButtonModel(
      color: const Color(0xFFE9A79B),
      text: "Save with ARM",
      icon: AppAssets.investIcon,
      iconColor: const Color(0xFF6B1400),
    ),
    QuickButtonModel(
      color: const Color(0xFF85FBBD),
      text: "Earn with Us",
      icon: AppAssets.investIcon,
      iconColor: const Color(0xFF06A77D),
    ),
    QuickButtonModel(
      color: const Color(0xFFD9D9D9),
      text: "Get Loan",
      icon: AppAssets.lendaTabIcon,
      iconColor: const Color(0xFF0384FF),
    ),
    //
    QuickButtonModel(
      color: const Color(0xFFE9A79B),
      text: "ARM\neStatement",
      icon: AppAssets.fileIcon,
      iconColor: const Color(0xFF6B1400),
    ),
    QuickButtonModel(
      color: const Color(0xFF85FBBD),
      text: "Earn with Us\neStatement",
      icon: AppAssets.fileIcon,
      iconColor: const Color(0xFF06A77D),
    ),
    QuickButtonModel(
      color: const Color(0xFFD9D9D9),
      text: "Wallet\neStatement",
      icon: AppAssets.fileIcon,
      iconColor: const Color(0xFF054B99),
    ),
  ];
}
