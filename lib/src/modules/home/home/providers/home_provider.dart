import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../models/quick_button_model.dart";

final homeProvider = Provider((ref) => HomeProvider());

class HomeProvider {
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
