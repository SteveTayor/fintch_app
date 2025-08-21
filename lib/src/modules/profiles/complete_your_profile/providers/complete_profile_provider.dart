import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../add_documents/providers/add_documents_provider.dart";
import "../../add_documents/views/add_documents_screen.dart";
import "../../bank_details/provider/bank_details_provider.dart";
import "../../bank_details/views/bank_details_screen.dart";
import "../../business_details/providers/business_details_provider.dart";
import "../../business_details/views/business_details_screen.dart";
import "../../next_of_kin_info/next_of_kin_info_provider.dart";
import "../../next_of_kin_info/views/next_of_kin_info_screen.dart";
import "../../personal_info/providers/personal_info_provider.dart";
import "../../personal_info/views/personal_info_screen.dart";

final completeProfileProvider = Provider<CompleteProfileProvider>(
  (ref) => CompleteProfileProvider(ref),
);

class CompleteProfileProvider {
  final Ref _ref;
  CompleteProfileProvider(this._ref);

  void onPersonalDetails() {
    _populatePersonalDetails();
    navigator.pushNamed(PersonalInfoScreen.routeName);
  }

  void onBusinessDetails() {
    _populateBusinessDetails();
    navigator.pushNamed(BusinessDetailsScreen.routeName);
  }

  void onNextOfKin() {
    _populateNextofKinDetails();
    navigator.pushNamed(NextOfKinInfoScreen.routeName);
  }

  void onBankDetails() {
    _populateBankDetails();
    navigator.pushNamed(BankDetailsScreen.routeName);
  }

  void onDocumentDetails() {
    navigator.pushNamed(AddDocumentsScreen.routeName);
  }

  void onArmBankDetails() {}

  void _populateDocuments() {
    // implement _populateNextofKin
    var loanDetails = _ref.read(globalProvider).loanProfileDetails.valueOrNull;
    if (loanDetails == null) return;
    var addDoc = loanDetails.loanDocumentDetails;
    if (addDoc == null) return;
    var provider = _ref.read(addDocumentsProvider);

    provider.idType = addDoc.identityCard;
    // provider.relationship = nok.relationship;
    // provider.phoneCtrl.text = nok.phoneNumber;
    // provider.emailCtrl.text = nok.email;
    // provider.addressCtrl.text = nok.address;
    // provider.lastNameCtrl.text = nok.lastName;
    // provider.gender = nok.gender;
  }

  void _populateBankDetails() {
    // implement _populateNextofKin
    var loanDetails = _ref.read(globalProvider).loanProfileDetails.valueOrNull;
    if (loanDetails == null) return;
    var bankDt = loanDetails.bankDetails;
    if (bankDt == null) return;
    var provider = _ref.read(bankDetailsProvider);

    provider.bankName = bankDt.bankName;
    provider.hasOnlineBanking = bankDt.hasOnlineBanking == true ? "Yes" : "No";
    provider.wasLoanTakenBefore =
        bankDt.wasLoanTakenWithinTheLast12Months == true ? "Yes" : "No";
    provider.emailCtrl.text = bankDt.email;
  }

  void _populateNextofKinDetails() {
    // implement _populateNextofKin
    var loanDetails = _ref.read(globalProvider).loanProfileDetails.valueOrNull;
    if (loanDetails == null) return;
    var nok = loanDetails.nextOfKinDetails;
    if (nok == null) return;
    var provider = _ref.read(nextOfKinInfoProvider);
    provider.shouldUpdate = true;
    provider.firstNameCtrl.text = nok.firstName;
    provider.relationship = nok.relationship;
    provider.phoneCtrl.text = nok.phoneNumber;
    provider.emailCtrl.text = nok.email;
    provider.addressCtrl.text = nok.address;
    provider.lastNameCtrl.text = nok.lastName;
    provider.gender = nok.gender;
  }

  void _populatePersonalDetails() {
    var profile = _ref.read(homeProvider).userProfile;
    if (profile == null) {
      debugPrint("Error: userProfile is null in _populatePersonalDetails");
      return; // Exit early or handle the null case
    }

    var provider = _ref.read(personalInfoProvider);
    provider.shouldUpdate = true;
    provider.accountType = profile.accountType ?? '';
    provider.title = profile.title ?? '';
    provider.firstNameCtrl.text = profile.firstName ?? '';
    provider.lastNameCtrl.text = profile.lastName ?? '';
    provider.emailCtrl.text = profile.email ?? '';
    provider.phoneCtrl.text = profile.phoneNumber ?? '';
    provider.genderCtrl.text = profile.gender ?? '';
    provider.bvnCtrl.text = profile.bvn ?? '';
    provider.ninCtrl.text = profile.nin ?? '';
    provider.dateOfBirthCtrl.text = profile.dob ?? '';
    provider.addressCtrl.text = profile.address ?? '';
    provider.countryCtrl.text = profile.country ?? '';
    provider.state = profile.state ?? '';
    provider.updateCities();
    provider.city = profile.city ?? '';
    provider.residentialStatus = profile.residentialStatus ?? '';
    provider.wdymtta = profile.wdymtta ?? '';
    provider.maritalStatus = profile.maritalStatus ?? '';
    provider.educationalLevel = profile.eduLevel ?? '';
    provider.numberofDependantsCtrl.text =
        profile.noOfDependents?.toString() ?? '0';
    provider.howDidYouHear = profile.referredByOption ?? '';
    provider.answerCtrl.text = profile.referredByAnswer ?? '';
  }

  void _populateBusinessDetails() {
    var loanDetails = _ref.read(globalProvider).loanProfileDetails.valueOrNull;
    if (loanDetails == null) return;
    var business = loanDetails.organizationDetails;
    if (business == null) return;
    var provider = _ref.read(businessDetailsProvider);
    provider.shouldUpdate = true;
    provider.businessType = business.businessType;
    provider.businessNameCtrl.text = business.businessName ?? '';
    provider.positionInOrgCtrl.text = business.positionInOrg ?? '';
    provider.shareInOrgCtrl.text = business.shareInOrg ?? '';
    provider.rcNumberCtrl.text = business.rcNum ?? '';
    provider.establishmentCtrl.text =
        business.establishmentDate?.formatDateForUser ?? '';
    provider.pickedEstablishmentDate = business.establishmentDate;
    provider.businessAddressCtrl.text = business.businessAddress ?? '';

    provider.countryCtrl.text = business.country ?? '';
    provider.businessState = business.state ?? '';
    provider.updateBusinessCities();
    provider.businessCity = business.city ?? '';
    provider.ownedOrRented = business.ownedOrRented ?? '';
    provider.numberOfOutletsCtrl.text = business.noOfOutlets?.toString() ?? '';
    provider.totalEmployeesCtrl.text =
        business.totalEmployees?.toString() ?? '';
    provider.salesMethod = business.salesMethod ?? '';
    provider.industryType = business.industry ?? '';
    provider.monthlySalesCtrl.text = business.monthlySales ?? '';
    provider.monthlyExpensesCtrl.text = business.monthlyExpenses ?? '';
    provider.businessDuration = business.businessDuration ?? '';
    provider.isWomenLed = business.womenLed ?? false;
    provider.isShariaCom = business.shariaCom ?? false;
    provider.tinCtrl.text = business.tin ?? '';
    provider.isRegistered = business.registered ?? false;
    provider.whenDidYouMoveCtrl.text =
        business.whenDidYouMoveToThisBusinessLocation?.formatDateForServer ??
            '';
    provider.pickedWhenDidYouMoveDate =
        business.whenDidYouMoveToThisBusinessLocation;
  }
}
