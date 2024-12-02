import "package:flutter/material.dart";

class LoanViewTabBar extends StatelessWidget {
  const LoanViewTabBar({
    required this.controller,
    super.key,
  });

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: TabBar(
        controller: controller,
        tabs: const [
          Tab(text: "All Loans"),
          Tab(text: "Approved"),
          Tab(text: "Pending"),
          Tab(text: "Paid"),
        ],
      ),
    );
  }
}
