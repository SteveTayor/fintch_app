// ignore_for_file: lines_longer_than_80_chars

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";

import "../../../../services/api/models/loan/get_loan_by_id_response.dart";
import "../providers/offer_letter_provider.dart";

class OfferLetterScreen extends ConsumerStatefulWidget {
  const OfferLetterScreen(this.record, {super.key});

  final GetLoanByIdResponse record;

  @override
  ConsumerState<OfferLetterScreen> createState() => _OfferLetterScreenState();
}

class _OfferLetterScreenState extends ConsumerState<OfferLetterScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(offerLetterProvider).accepted =
        widget.record.acceptLoanOffer ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(offerLetterProvider);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("Offer Letter"),
      ),
      bottomNavigationBar: BottomNavForButtons(
        height: 80,
        child: AppElevatedButton(
          text: "Accept Loan",
          onPressed: provider.accepted
              ? null
              : () => provider.onAcceptOffer(widget.record.id),
        ),
        // child: Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceAround,
        //   children: [
        //     AppElevatedButton(
        //       text: "Accept Loan",
        //       onPressed: provider.accepted
        //           ? null
        //           : () => provider.onAcceptOffer(widget.record.id),
        //     ),
        //     AppOutlinedButton(
        //       text: "Download Letter",
        //       onPressed: provider.onDownloadLetter,
        //     ),
        //   ],
        // ),
      ),
      body: OfferLetterWidget(widget.record),
    );
  }
}

class OfferLetterWidget extends StatelessWidget {
  const OfferLetterWidget(this.record, {super.key});

  final GetLoanByIdResponse record;

  @override
  Widget build(BuildContext context) {
    // Define a common text style
    TextStyle baseStyle = const TextStyle(fontSize: 16, color: Colors.black);
    TextStyle headerStyle = baseStyle.copyWith(fontWeight: FontWeight.bold);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: RichText(
          text: TextSpan(
            style: baseStyle,
            children: [
              const TextSpan(text: "24 February, 2025\n\n"),
              TextSpan(text: "THE MANAGING DIRECTOR\n", style: headerStyle),
              const TextSpan(text: "Clicom Networks,\n\n"),
              const TextSpan(text: "No. 7 Raimi Omole Street, Imo Ilesa.,\n\n"),
              const TextSpan(text: "Osun.\n\n"),
              const TextSpan(text: "Attention: Oluwatosin Ayodele\n\n"),
              const TextSpan(text: "Dear Sir/Ma,\n\n"),
              TextSpan(
                text:
                    "OFFER FOR Working Capital OF five thousand naira (₦5,000)\n",
                style: headerStyle,
              ),
              const TextSpan(
                text: "Sequel to your application for a Working Capital, "
                    "we are pleased to inform you that the Management of "
                    "Trade Lenda has approved the request under the following "
                    "terms and conditions:\n\n",
              ),
              TextSpan(
                text: "SUMMARY OF TERMS AND CONDITIONS:\n",
                style: headerStyle,
              ),
              const TextSpan(
                text: "LENDER:\nTrade Lenda Com Limited\n\n"
                    "BORROWER:\nClicom Networks\n\n"
                    "AMOUNT:\nTotal amount of five thousand naira (₦5,000)\n\n"
                    "PURPOSE:\nPay Salary\n\n"
                    "TENOR:\n30 Days\n\n"
                    "DISBURSEMENT:\nDisbursement will be made at once to customer’s account provided on our platform (1035679644, TradeLenda Wallet)\n\n"
                    "REPAYMENT:\nMonthly interest repayment while Principal+ Interest on the final month to be paid on demand and/or expiry of the facility whichever is earlier to an account provided by Trade Lenda. In case of LPOs, payment shall be in full with interest\n\n"
                    "REPAYMENT SOURCE:\nCash flow from operations and/or any source acceptable to the Lender (as approved).\n\n"
                    "SECURITY/SUPPORT:\nPersonal guarantee of the MD/CEO. Charge over Clicom Networks inventory and purchase order inflows.\n\n"
                    "PRICING:\nThe facility will bear a 5% monthly all inclusive.\n\n"
                    "DOCUMENTATION:\nThe loan facility described above will be subject to this document execution and other documentation which will contain terms and conditions, and covenants satisfactory in form and substance to the lender, including but not limited to those described in this document.\n\n"
                    "METHOD OF LOAN PAYMENT:\nThe Borrower shall fund account to accommodate monthly interest and on the maturity date to allow for auto debit. Should the customer choose early repayment, same shall be done to the below accounts with customer’s ID as reference\n\n"
                    "EARLY REPAYMENT ACCOUNT DETAILS\n"
                    "Zenith: Trade Lenda Com Ltd – 1215738966 (NGN)\n"
                    "FSDH: Trade Lenda Com Ltd - 1000128813 (NGN)\n\n"
                    "DEFAULT:\nThe occurrence of any of the following events shall constitute a Default by the BORROWER of the terms of this loan agreement and promissory note:\n"
                    "• BORROWER’S failure to pay any amount due as principal or interest on the date required under this loan agreement.\n"
                    "• BORROWER seeks an order of relief under the Federal Bankruptcy laws.\n"
                    "• A federal tax lien is filed against the assets of BORROWER.\n\n"
                    "OTHER DEFAULT PROVISIONS:\n"
                    "Addressee and Address to which LENDER is to give BORROWER written notice of default... (text truncated for brevity)\n\n"
                    "Notwithstanding the terms and conditions of this offer, the Lender reserves the right to demand immediate repayment and/or alter the terms at any time at its sole discretion.\n\n"
                    "Kindly signify your acceptance of this offer by acknowledging/signing and returning the counterpart copy of this letter to the Lender.\n\n"
                    "This offer is open for acceptance within 14 days of the date of the offer after which it will lapse.\n\n"
                    "Yours faithfully,\n\n"
                    "For: Trade Lenda\n"
                    "______________________\n"
                    "Adeshina Adewunmi\n"
                    "MEMORANDUM OF ACCEPTANCE\n"
                    "The common seal of ……………………………………………… Is hereunto affixed in acceptance of the terms and conditions of this offer in the presence of:\n\n"
                    "Oluwatosin Ayodele\n"
                    "______________________\n\n"
                    "DIRECTOR\n"
                    "Oluwatosin Ayodele\n"
                    "______________________\n\n"
                    "DIRECTOR/GUARANTOR\n",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
