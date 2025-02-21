import "package:flutter/material.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../../services/api/models/loan/get_loan_by_id_response.dart";

class OfferLetterScreen extends StatefulWidget {
  const OfferLetterScreen(this.record, {super.key});

  final GetLoanByIdResponse record;

  @override
  State<OfferLetterScreen> createState() => _OfferLetterScreenState();
}

class _OfferLetterScreenState extends State<OfferLetterScreen> {
  late bool accepted;

  @override
  void initState() {
    super.initState();
    accepted = widget.record.acceptLoanOffer ?? false;
  }

  void onAcceptOffer(){
    
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("Offer Letter"),
      ),
      bottomNavigationBar: BottomNavForButtons(
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            AppElevatedButton(
              text: "Accept Loan",
              onPressed: () {},
            ),
            AppOutlinedButton(
              text: "Download Letter",
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text("The offer letter will appear here"),
      ),
    );
  }
}
