import "package:flutter/material.dart";

import "../../../configs/route_config.dart";
import "../../../modules/authentication/login/views/login_screen.dart";
import "../buttons/app_text_button.dart";

class AppErrorState extends StatefulWidget {
  const AppErrorState({
    required this.errorMsg,
    required this.onTryAgain,
    super.key,
  });

  final String errorMsg;
  final void Function() onTryAgain;

  @override
  State<AppErrorState> createState() => _AppErrorStateState();
}

class _AppErrorStateState extends State<AppErrorState> {
  bool get shouldLogin => widget.errorMsg.toLowerCase().contains("login");

  void onLogin() {
    // opens the login page and specifies where it came from
    navigator.pushNamed(
      LoginScreen.routeName,
      arguments: ModalRoute.of(context)?.settings.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // height: AppConstant.onBuddyStateHeight + 90,
      child: Center(
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // AppAssetImage(
              //   AppAssets.appleIcon,
              //   // height: AppConstant.onBuddyStateHeight,
              // ),
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  widget.errorMsg,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.black54,
                      ),
                ),
              ),
              AppTextButton(
                text: shouldLogin ? "Login" : "Try Again",
                onPressed: shouldLogin ? onLogin : widget.onTryAgain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
