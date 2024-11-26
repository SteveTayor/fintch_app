abstract class AppAssets {
  // Onboarding png images
  static final lockedPadlock = _pngPath("locked_padlock");
  static final unloackedPadloc = _pngPath("unlocked_padlock");
  static final onboardingImg1 = _pngPath("onboarding_img_1");
  static final onboardingImg2 = _pngPath("onboarding_img_2");
  static final onboardingImg3 = _pngPath("onboarding_img_3");
  static final signUpLogo = _pngPath("sign_up_logo");
  static final verifyAcctImg = _pngPath("verify_acct_img");
  static final logoPng = _pngPath("logo_png");

  // Onboarding svg images
  static final onboardingLogo = _svgPath("onboarding_logo");
  static final failed = _svgPath("failed");
  static final loginAesthetics = _svgPath("login_aesthetics");
  static final logo = _svgPath("logo");
  static final onboardingImg3Aesthetics =
      _svgPath("onboarding_img_3_aesthetics");
  static final profileIcon = _svgPath("profile_icon");
  static final success = _svgPath("success_checkmark");
  static final fullLogo = _svgPath("full_logo");
  static final nigerianFlagIcon = _svgPath("nigerian_flag_icon");

  static String _pngPath(String assetName) => "assets/png/$assetName.png";
  static String _svgPath(String assetName) => "assets/svg/$assetName.svg";
}
