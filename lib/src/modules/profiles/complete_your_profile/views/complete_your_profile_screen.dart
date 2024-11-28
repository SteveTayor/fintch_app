import "package:flutter/material.dart";

class CompleteYourProfileScreen extends StatelessWidget {
  static const routeName = "/complete_your_profile";
  const CompleteYourProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: const [
            Text("Complete your profile"),
            Text(
              "The Securities and Exchange Commission requires that we "
              "collect and  verify the details below",
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFEFF0F6),
              ),
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Personal Info"),
                    Chip(
                      label: Text("Pending"),
                      shape: StadiumBorder(),
                    ),
                    Icon(Icons.arrow_forward_ios),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
