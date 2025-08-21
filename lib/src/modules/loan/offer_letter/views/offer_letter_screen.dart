// ignore_for_file: lines_longer_than_80_chars

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";

import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../services/api/models/loan/get_loan_by_id_response.dart";
import "../../../../services/api/models/loan/loan_record_model.dart";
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

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("Offer Letter"),
        ),
        bottomNavigationBar: BottomNavForButtons(
          height: 80,
          child: Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: AppElevatedButton(
              text: "Accept Loan",
              onPressed: provider.accepted
                  ? null
                  : () => provider.onAcceptOffer(widget.record.id),
            ),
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
      ),
    );
  }
}

// class OfferLetterWidget extends StatelessWidget {
//   const OfferLetterWidget(this.record, {super.key});

//   final GetLoanByIdResponse record;

//   @override
//   Widget build(BuildContext context) {
//     // Define a common text style
//     TextStyle baseStyle = const TextStyle(fontSize: 16, color: Colors.black);
//     TextStyle headerStyle = baseStyle.copyWith(fontWeight: FontWeight.bold);

//     return Scaffold(
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: RichText(
//           text: TextSpan(
//             style: baseStyle,
//             children: [
//               const TextSpan(text: "24 February, 2025\n\n"),
//               TextSpan(text: "THE MANAGING DIRECTOR\n", style: headerStyle),
//               const TextSpan(text: "Clicom Networks,\n\n"),
//               const TextSpan(text: "No. 7 Raimi Omole Street, Imo Ilesa.,\n\n"),
//               const TextSpan(text: "Osun.\n\n"),
//               const TextSpan(text: "Attention: Oluwatosin Ayodele\n\n"),
//               const TextSpan(text: "Dear Sir/Ma,\n\n"),
//               TextSpan(
//                 text:
//                     "OFFER FOR Working Capital OF five thousand naira (₦5,000)\n",
//                 style: headerStyle,
//               ),
//               const TextSpan(
//                 text: "Sequel to your application for a Working Capital, "
//                     "we are pleased to inform you that the Management of "
//                     "Trade Lenda has approved the request under the following "
//                     "terms and conditions:\n\n",
//               ),
//               TextSpan(
//                 text: "SUMMARY OF TERMS AND CONDITIONS:\n",
//                 style: headerStyle,
//               ),
//               const TextSpan(
//                 text: "LENDER:\nTrade Lenda Com Limited\n\n"
//                     "BORROWER:\nClicom Networks\n\n"
//                     "AMOUNT:\nTotal amount of five thousand naira (₦5,000)\n\n"
//                     "PURPOSE:\nPay Salary\n\n"
//                     "TENOR:\n30 Days\n\n"
//                     "DISBURSEMENT:\nDisbursement will be made at once to customer’s account provided on our platform (1035679644, TradeLenda Wallet)\n\n"
//                     "REPAYMENT:\nMonthly interest repayment while Principal+ Interest on the final month to be paid on demand and/or expiry of the facility whichever is earlier to an account provided by Trade Lenda. In case of LPOs, payment shall be in full with interest\n\n"
//                     "REPAYMENT SOURCE:\nCash flow from operations and/or any source acceptable to the Lender (as approved).\n\n"
//                     "SECURITY/SUPPORT:\nPersonal guarantee of the MD/CEO. Charge over Clicom Networks inventory and purchase order inflows.\n\n"
//                     "PRICING:\nThe facility will bear a 5% monthly all inclusive.\n\n"
//                     "DOCUMENTATION:\nThe loan facility described above will be subject to this document execution and other documentation which will contain terms and conditions, and covenants satisfactory in form and substance to the lender, including but not limited to those described in this document.\n\n"
//                     "METHOD OF LOAN PAYMENT:\nThe Borrower shall fund account to accommodate monthly interest and on the maturity date to allow for auto debit. Should the customer choose early repayment, same shall be done to the below accounts with customer’s ID as reference\n\n"
//                     "EARLY REPAYMENT ACCOUNT DETAILS\n"
//                     "Zenith: Trade Lenda Com Ltd – 1215738966 (NGN)\n"
//                     "FSDH: Trade Lenda Com Ltd - 1000128813 (NGN)\n\n"
//                     "DEFAULT:\nThe occurrence of any of the following events shall constitute a Default by the BORROWER of the terms of this loan agreement and promissory note:\n"
//                     "• BORROWER’S failure to pay any amount due as principal or interest on the date required under this loan agreement.\n"
//                     "• BORROWER seeks an order of relief under the Federal Bankruptcy laws.\n"
//                     "• A federal tax lien is filed against the assets of BORROWER.\n\n"
//                     "OTHER DEFAULT PROVISIONS:\n"
//                     "Addressee and Address to which LENDER is to give BORROWER written notice of default... (text truncated for brevity)\n\n"
//                     "Notwithstanding the terms and conditions of this offer, the Lender reserves the right to demand immediate repayment and/or alter the terms at any time at its sole discretion.\n\n"
//                     "Kindly signify your acceptance of this offer by acknowledging/signing and returning the counterpart copy of this letter to the Lender.\n\n"
//                     "This offer is open for acceptance within 14 days of the date of the offer after which it will lapse.\n\n"
//                     "Yours faithfully,\n\n"
//                     "For: Trade Lenda\n"
//                     "______________________\n"
//                     "Adeshina Adewunmi\n"
//                     "MEMORANDUM OF ACCEPTANCE\n"
//                     "The common seal of ……………………………………………… Is hereunto affixed in acceptance of the terms and conditions of this offer in the presence of:\n\n"
//                     "Oluwatosin Ayodele\n"
//                     "______________________\n\n"
//                     "DIRECTOR\n"
//                     "Oluwatosin Ayodele\n"
//                     "______________________\n\n"
//                     "DIRECTOR/GUARANTOR\n",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class OfferLetterWidget extends ConsumerWidget {
  const OfferLetterWidget(this.record, {super.key});

  final GetLoanByIdResponse record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(offerLetterProvider);
    final globalState = ref.watch(globalProvider);
    final personalLoan = globalState.loans.value?.firstWhere(
      (loan) => loan.id == record.id,
    );
    final sureties = globalState.guarantors.value!.first;

    // Define text styles
    TextStyle baseStyle =
        const TextStyle(fontSize: 14, color: Colors.black, height: 1.5);
    TextStyle headerStyle =
        baseStyle.copyWith(fontWeight: FontWeight.bold, fontSize: 16);
    TextStyle boldStyle = baseStyle.copyWith(fontWeight: FontWeight.bold);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          RichText(
            text: TextSpan(
              style: baseStyle,
              children: [
                TextSpan(
                    text:
                        "${record.acceptLoanOfferDate?.formatDateForUser ?? DateTime.now().formatDateForUser}\n\n"),
                TextSpan(text: "THE MANAGING DIRECTOR\n", style: headerStyle),
                TextSpan(
                  text:
                      "${personalLoan!.loanDetails.organizationDetails?.businessName ?? ""},\n\n",
                ),
                TextSpan(
                  text:
                      "${personalLoan.loanDetails.organizationDetails?.businessAddress ?? ''},\n\n",
                ),
                TextSpan(
                  text:
                      "${personalLoan.loanDetails.organizationDetails?.city ?? ''}.\n\n",
                ),
                TextSpan(
                  text:
                      "${personalLoan.loanDetails.organizationDetails?.state ?? ''}.\n\n",
                ),
                TextSpan(
                  text:
                      "Attention: ${'${personalLoan.firstName} ${personalLoan.lastName}'}\n\n",
                ),
                const TextSpan(text: "Dear Sir/Ma,\n\n"),
                TextSpan(
                  text:
                      "OFFER FOR ${record.loanType.toUpperCase()} OF ${provider.amountInWords(record.amount)} (₦${record.amount.toMoneyFormat})\n\n",
                  style: headerStyle,
                ),
                TextSpan(
                  text: "Sequel to your application for a ${record.loanType}, "
                      "we are pleased to inform you that the Management of "
                      "Trade Lenda has approved the request under the following "
                      "terms and conditions:\n\n",
                ),
                TextSpan(
                  text: "SUMMARY OF TERMS AND CONDITIONS:\n\n",
                  style: boldStyle,
                ),
              ],
            ),
          ),

          // Terms and Conditions Section
          _buildTermsSection(baseStyle, boldStyle, provider, personalLoan),

          // Closing Section
          RichText(
            text: TextSpan(
              style: baseStyle,
              children: const [
                TextSpan(
                  text:
                      "Notwithstanding the terms and conditions of this offer, the Lender reserves the right to demand immediate repayment and/or alter the terms at any time at its sole discretion.\n\n"
                      "Kindly signify your acceptance of this offer by acknowledging/signing and returning the counterpart copy of this letter to the Lender.\n\n"
                      "This offer is open for acceptance within 14 days of the date of the offer after which it will lapse.\n\n"
                      "Yours faithfully,\n\n"
                      "For: ",
                ),
                TextSpan(
                  text: "Trade Lenda \n\n",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),

          // Signature Section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TradeLenda signature image
                Image.network(
                  "https://tradelenda.com/static/media/Adeshina%20Signature-01.0ad1183ccd42d618007b.png",
                  height: 30,
                  width: 200,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 8),
                const SizedBox(height: 8),
                Container(
                  width: 200,
                  height: 1,
                  color: Colors.black,
                ),
                const SizedBox(height: 4),
                Text(
                  "Adeshina Adewunmi",
                  style: boldStyle,
                ),
                Text(
                  "MANAGING DIRECTOR",
                  style: baseStyle.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // Memorandum of Acceptance Section
          SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "MEMORANDUM OF ACCEPTANCE",
                    style: boldStyle.copyWith(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "The common seal of  ...................................... "
                  "is hereunto affixed in acceptance of the terms and conditions "
                  "of this offer in the presence of:",
                  style: baseStyle,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Signature fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildSignatureField(
                      "${personalLoan.firstName} ${personalLoan.lastName}",
                      "DIRECTOR",
                    ),
                    _buildSignatureField(
                      "${sureties.firstName} ${sureties.lastName}" ??
                          "${personalLoan.firstName} ${personalLoan.lastName}",
                      "DIRECTOR/GUARANTOR",
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 30,
          ),
        ],
      ),
    );
  }

  Widget _buildTermsSection(
    TextStyle baseStyle,
    TextStyle boldStyle,
    OfferLetterProvider provider,
    LoanRecordModel? personalLoan,
  ) {
    return RichText(
      text: TextSpan(
        style: baseStyle,
        children: [
          TextSpan(text: "LENDER:\n", style: boldStyle),
          const TextSpan(text: "Trade Lenda Com Limited\n\n"),
          TextSpan(text: "BORROWER:\n", style: boldStyle),
          TextSpan(
            text:
                "${'${personalLoan!.firstName} ${personalLoan.lastName}'}\n\n",
          ),
          TextSpan(text: "AMOUNT:\n", style: boldStyle),
          TextSpan(
            text:
                "Total amount of ${provider.amountInWords(record.amount)} (₦${record.amount.toMoneyFormat})\n\n",
          ),
          TextSpan(text: "PURPOSE:\n", style: boldStyle),
          TextSpan(text: "${record.reason}\n\n"),
          TextSpan(text: "TENOR:\n", style: boldStyle),
          TextSpan(text: "${record.loanTenor}\n\n"),
          TextSpan(text: "DISBURSEMENT:\n", style: boldStyle),
          TextSpan(
            text:
                "Disbursement will be made at once to customer's account provided on our platform (${personalLoan.loanDetails.armUserBankDetails?.bankAccountNumber ?? ""}, TradeLenda Wallet)\n\n",
          ),
          TextSpan(text: "REPAYMENT:\n", style: boldStyle),
          const TextSpan(
            text:
                "Monthly interest repayment while Principal+ Interest on the final month to be paid on demand and/or expiry of the facility whichever is earlier to an account provided by Trade Lenda. In case of LPOs, payment shall be in full with interest\n\n",
          ),
          TextSpan(text: "REPAYMENT SOURCE:\n", style: boldStyle),
          const TextSpan(
            text:
                "Cash flow from operations and/or any source acceptable to the Lender (as approved).\n\n",
          ),
          TextSpan(text: "SECURITY/SUPPORT:\n", style: boldStyle),
          TextSpan(
            text:
                "Personal guarantee of the MD/CEO. Charge over ${personalLoan.loanDetails.organizationDetails?.businessName ?? ''} inventory and purchase order inflows.\n\n",
          ),
          TextSpan(text: "PRICING:\n", style: boldStyle),
          TextSpan(
            text:
                "The facility will bear a ${record.interest}% monthly all inclusive.\n\n",
          ),
          TextSpan(text: "TOTAL REPAYMENT AMOUNT:\n", style: boldStyle),
          TextSpan(
            text:
                "₦${provider.calculateTotalRepayment(record).toMoneyFormat}\n\n",
          ),
          if (record.monthlyRepaymentAmount != null) ...[
            TextSpan(text: "MONTHLY REPAYMENT:\n", style: boldStyle),
            TextSpan(
              text: "₦${record.monthlyRepaymentAmount!.toMoneyFormat}\n\n",
            ),
          ],
          if (record.paybackDate != null) ...[
            TextSpan(text: "MATURITY DATE:\n", style: boldStyle),
            TextSpan(text: "${record.paybackDate!.formatDateForUser}\n\n"),
          ],
          TextSpan(text: "DOCUMENTATION:\n", style: boldStyle),
          const TextSpan(
            text:
                "The loan facility described above will be subject to this document execution and other documentation which will contain terms and conditions, and covenants satisfactory in form and substance to the lender, including but not limited to those described in this document.\n\n",
          ),
          TextSpan(text: "METHOD OF LOAN PAYMENT:\n", style: boldStyle),
          const TextSpan(
            text:
                "The Borrower shall fund account to accommodate monthly interest and on the maturity date to allow for auto debit. Should the customer choose early repayment, same shall be done to the below accounts with customer's ID as reference\n\n",
          ),
          TextSpan(text: "EARLY REPAYMENT ACCOUNT DETAILS\n", style: boldStyle),
          const TextSpan(
            text: "Zenith: Trade Lenda Com Ltd – 1215738966 (NGN)\n"
                "FSDH: Trade Lenda Com Ltd - 1000128813 (NGN)\n\n",
          ),
          TextSpan(text: "DEFAULT:\n", style: boldStyle),
          const TextSpan(
            text:
                "The occurrence of any of the following events shall constitute a Default by the BORROWER of the terms of this loan agreement and promissory note:\n"
                "• BORROWER'S failure to pay any amount due as principal or interest on the date required under this loan agreement.\n"
                "• BORROWER seeks an order of relief under the Federal Bankruptcy laws.\n"
                "• A federal tax lien is filed against the assets of BORROWER.\n\n",
          ),
        ],
      ),
    );
  }

  Widget _buildSignatureField(String name, String title) {
    return Column(
      children: [
        Text(
          name,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 10),
        Container(
          width: 150,
          height: 1,
          color: Colors.black,
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
