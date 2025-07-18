import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";

// final offerLetterProvider = ChangeNotifierProvider(
//   (ref) => OfferLetterProvider(ref.read(apiServiceProvider)),
// );

// class OfferLetterProvider extends ChangeNotifier {
//   final ApiService _service;
//   OfferLetterProvider(this._service);

//   bool accepted = false;

//   Future<void> onAcceptOffer(String id) async {
//     try {
//       showLoading("Accepting offer...");
//       await _service.acceptLoanOffer(id);
//       accepted = true;
//       notifyListeners();
//       cancelLoading();
//       showText("Loan offer accepted successfully");
//     } catch (e) {
//       showError(e);
//     }
//   }

//   void onDownloadLetter() {}
// }

import "../../../../services/api/models/loan/get_loan_by_id_response.dart";

final offerLetterProvider = ChangeNotifierProvider(
  (ref) => OfferLetterProvider(ref.read(apiServiceProvider)),
);

class OfferLetterProvider extends ChangeNotifier {
  final ApiService _service;
  OfferLetterProvider(this._service);

  bool accepted = false;

  Future<void> onAcceptOffer(String id) async {
    try {
      showLoading("Accepting offer...");
      await _service.acceptLoanOffer(id);
      accepted = true;
      notifyListeners();
      cancelLoading();
      showText("Loan offer accepted successfully");
    } catch (e) {
      showError(e);
    }
  }

  void onDownloadLetter() {
    // Implement download functionality
  }

  // Formatting methods
  // String formatAmount(num amount) {
  //   final formatter = NumberFormat('#,###');
  //   return formatter.format(amount);
  // }

  // String formatDate(DateTime date) {
  //   return DateFormat('dd MMMM, yyyy').format(date);
  // }

  String amountInWords(num amount) {
    // Basic number to words conversion
    final Map<int, String> units = {
      0: "zero",
      1: "one",
      2: "two",
      3: "three",
      4: "four",
      5: "five",
      6: "six",
      7: "seven",
      8: "eight",
      9: "nine",
    };

    final Map<int, String> teens = {
      10: "ten",
      11: "eleven",
      12: "twelve",
      13: "thirteen",
      14: "fourteen",
      15: "fifteen",
      16: "sixteen",
      17: "seventeen",
      18: "eighteen",
      19: "nineteen",
    };

    final Map<int, String> tens = {
      20: "twenty",
      30: "thirty",
      40: "forty",
      50: "fifty",
      60: "sixty",
      70: "seventy",
      80: "eighty",
      90: "ninety",
    };

    if (amount == 0) return "zero naira";

    int intAmount = amount.toInt();

    if (intAmount < 10) {
      return "${units[intAmount]} naira";
    } else if (intAmount < 20) {
      return "${teens[intAmount]} naira";
    } else if (intAmount < 100) {
      int tensDigit = (intAmount ~/ 10) * 10;
      int unitsDigit = intAmount % 10;
      String result = tens[tensDigit]!;
      if (unitsDigit > 0) {
        result += " ${units[unitsDigit]}";
      }
      return "$result naira";
    } else if (intAmount < 1000) {
      int hundreds = intAmount ~/ 100;
      int remainder = intAmount % 100;
      String result = "${units[hundreds]} hundred";
      if (remainder > 0) {
        result += ' ${amountInWords(remainder).replaceAll(' naira', '')}';
      }
      return "$result naira";
    } else if (intAmount < 1000000) {
      int thousands = intAmount ~/ 1000;
      int remainder = intAmount % 1000;
      String result =
          '${amountInWords(thousands).replaceAll(' naira', '')} thousand';
      if (remainder > 0) {
        result += ' ${amountInWords(remainder).replaceAll(' naira', '')}';
      }
      return "$result naira";
    } else {
      // For larger amounts, fall back to formatted number
      return "${amount.toMoneyFormat} naira";
    }
  }

  num calculateTotalRepayment(GetLoanByIdResponse record) {
    // Use the record's total repayment amount if available, otherwise calculate
    return record.totalrepaymentAmount ??
        (record.amount + (record.amount * record.interest / 100));
  }

  // Validation methods
  bool isOfferValid() {
    // Check if offer is still valid (within 14 days)
    return true; // Implement your validation logic
  }

  bool canAcceptOffer() {
    return !accepted && isOfferValid();
  }

  // Utility methods for letter generation
  String getCompanyName(GetLoanByIdResponse record) {
    return record.merchantBusinessName;
  }

  String getCustomerEmail(GetLoanByIdResponse record) {
    return record.email;
  }

  String getLoanPurpose(GetLoanByIdResponse record) {
    return record.reason;
  }

  String getAccountNumber(GetLoanByIdResponse record) {
    return record.merchantAccountNumber;
  }

  String getInterestRate(GetLoanByIdResponse record) {
    return "${record.interest}%";
  }

  String getLoanTenor(GetLoanByIdResponse record) {
    return record.loanTenor;
  }

  String getMaturityDate(GetLoanByIdResponse record) {
    return record.paybackDate != null
        ? record.paybackDate.toString()
        : "To be determined";
  }

  String getMonthlyRepayment(GetLoanByIdResponse record) {
    return record.monthlyRepaymentAmount != null
        ? "₦${record.monthlyRepaymentAmount!.toMoneyFormat}"
        : "To be determined";
  }
}
