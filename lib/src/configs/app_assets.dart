abstract class AppAssets {
  // Onboarding png images
  static final lockedPadlock = _pngPath("locked_padlock");
  static final unloackedPadloc = _pngPath("unlocked_padlock");
  static final onboardingImg1 = _pngPath("onboarding_img_1");
  static final onboardingImg2 = _pngPath("onboarding_img_2");
  static final onboardingImg3 = _pngPath("onboarding_img_3");
  static final onboarding2 = _pngPath("onboarding_2");
  static final signUpLogo = _pngPath("sign_up_logo");
  static final verifyAcctImg = _pngPath("verify_acct_img");
  static final logoPng = _pngPath("logo_png");

  // Onboarding svg images
  static final errorIcon = _svgPath("error_icon");
  static final onboardingLogo = _svgPath("onboarding_logo");
  static final failed = _svgPath("failed");
  static final loginAesthetics = _svgPath("login_aesthetics");
  static final logo = _svgPath("logo");
  static final onboardingImg3Aesthetics =
      _svgPath("onboarding_img_3_aesthetics");
  static final profileIcon = _svgPath("profile_icon");
  static final successCheckmark = _svgPath("success_checkmark");
  static final fullLogo = _svgPath("full_logo");
  static final nigerianFlagIcon = _svgPath("nigerian_flag_icon");
  static final whiteTradelendaFullLogo = _svgPath("white_tradelenda_full_logo");
  // dashboard svg
  static final balanceCardAesthetics = _svgPath("balance_card_aesthetics");
  static final billPaymentIcon = _svgPath("bill_payment_icon");
  static final dashboardProfileIcon = _svgPath("dashboard_profile_icon");
  static final debitIcon = _svgPath("debit_icon");
  static final fileIcon = _svgPath("file_icon");
  static final closeCircleIcon = _svgPath("close_circle_icon");
  static final fundWalletIcon = _svgPath("fund_wallet_icon");
  static final investIcon = _svgPath("invest_icon");
  static final homeTabIcon = _svgPath("home_tab_icon");
  static final investTabIcon = _svgPath("invest_tab_icon");
  static final lendaTabIcon = _svgPath("lenda_tab_icon");
  static final moreTabIcon = _svgPath("more_tab_icon");
  static final notificationBellIcon = _svgPath("notification_bell_icon");
  static final rewardIcon = _svgPath("reward_icon");
  static final supportIcon = _svgPath("support_icon");
  static final transferIcon = _svgPath("transfer_icon");
  static final walletIcon = _svgPath("wallet_icon");
  static final buyAirtimeShortcut = _svgPath("airtime_shortcut");
  static final buyDataShortcut = _svgPath("data_shortcut");
  static final getLoanShortcut = _svgPath("loan_shortcut");
  static final cableTvShortcut = _svgPath("cabletv_shortcut");
  static final electricityShortcut = _svgPath("electricity_shortcut");

  static final loanApprovedBox = _svgPath("loan_approved_box");
  static final loanPaidBox = _svgPath("loan_paid_box");
  static final loanPendingBox = _svgPath("loan_pending_box");
  static final loanBalanceBg1 = _svgPath("loan_balance_bg_1");
  static final loanBalanceBg2 = _svgPath("loan_balance_bg_2");
  static final loanBalanceBg3 = _svgPath("loan_balance_bg_3");

  static final loanViewEmptyState = _svgPath("loan_view_empty_state");

  static final investViewAesthetics1 = _svgPath("invest_view_aesthetics_1");
  static final investViewAesthetics2 = _svgPath("invest_view_aesthetics_2");
  static final investViewIcon1 = _svgPath("invest_view_icon_1");
  static final investViewIcon2 = _svgPath("invest_view_icon_2");

  static final logoutIcon = _svgPath("logout_icon");
  static final moreProfileIcon = _svgPath("more_profile_icon");
  static final moreSecurityIcon = _svgPath("more_security_icon");
  static final moreSupportIcon = _svgPath("more_support_icon");
  static final moreThemeIcon = _svgPath("more_theme_icon");
  static final moreWalletIcon = _svgPath("more_wallet_icon");
  static final headphoneIcon = _svgPath("headphone_icon");

  static final walletLimitIcon = _svgPath("wallet_limit_icon");
  static final walletUpgradeIcon = _svgPath("wallet_upgrade_icon");

  static final securityActivateBiometricsIcon =
      _svgPath("security_activate_biometrics_icon");
  static final securityChangePasswordIcon =
      _svgPath("security_change_password_icon");
  static final securityTransactionPinIcon =
      _svgPath("security_transaction_pin_icon");

  static final resetPinPadlockIcon = _svgPath("reset_pin_padlock_icon");

  static final investChartIcon = _svgPath("invest_chart_icon");
  static final investTrendIndicatorIcon = _svgPath("invest_trend_indicator");
  static final graphImage = _svgPath("graph");

  static final loanBoxIcon = _svgPath("loan_box_icon");
  static final loanBalanceAesthetics = _svgPath("loan_balance_aesthetics");
  static final loanBalanceIcon = _svgPath("loan_balance_icon");
  static final investmentBalanceIcon = _svgPath("investment_balance_icon");

  static final accountIcon = _svgPath("account_icon");
  static final bankIcon = _svgPath("bank_icon");

  static final transferWalletIcon = _svgPath("transfer_wallet_icon");
  static final airtimePurchase = _svgPath("airtime_purchase");
  static final cabletvPurchase = _svgPath("cabletv_purchase");
  static final databundlePurchase = _svgPath("data_bundle_purchase");
  static final electricityPurchase = _svgPath("electricity_bill_purchase");
  static final a9mobile = _svgPath("a9mobile");
  static final airtel = _svgPath("airtel");
  static final glo = _svgPath("glo");
  static final mtn = _svgPath("mtn");
  static final prepaid = _svgPath("prepaid");
  static final postpaid = _svgPath("postpaid");
  static final smile = _svgPath("smile");
  static final spectranet = _svgPath("spectranet");
  static final showmax = _svgPath("showmax");
  static final gotv = _pngPath("gotv");
  static final dstv = _pngPath("dstv");
  static final biometricIcon = _svgPath("bi_fingerprint");
  static final narration = _svgPath("narrate_icon");
  static final amountIcon = _svgPath("amount_icon");
  static final investmentDetailsIcon = _svgPath("investment_details_icon");

  static String _pngPath(String assetName) => "assets/png/$assetName.png";
  static String _svgPath(String assetName) => "assets/svg/$assetName.svg";
}
