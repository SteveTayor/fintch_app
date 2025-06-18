import "package:flutter/material.dart";

class AppLoadingState extends StatelessWidget {
  const AppLoadingState([
    this.message,
    Key? key,
  ]) : super(key: key);

  final String? message;

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      // height: AppConstant.onBuddyStateHeight + 90,
      child: Padding(
        padding: EdgeInsets.only(top: 70),
        child: Text("Loading..."),
      ),
    );
  }
}
