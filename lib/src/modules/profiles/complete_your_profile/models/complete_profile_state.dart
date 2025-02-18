class CompleteProfileState {
  final bool isProfileComplete;
  final bool isBusinessDetailsComplete;
  final bool isNextOfKinComplete;
  final bool isBankDetailsComplete;
  final bool isLoanDetailsComplete;
  final bool isArmBankDetailsComplete;

  CompleteProfileState({
    required this.isProfileComplete,
    required this.isBusinessDetailsComplete,
    required this.isNextOfKinComplete,
    required this.isBankDetailsComplete,
    required this.isLoanDetailsComplete,
    required this.isArmBankDetailsComplete,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CompleteProfileState &&
        other.isProfileComplete == isProfileComplete &&
        other.isBusinessDetailsComplete == isBusinessDetailsComplete &&
        other.isNextOfKinComplete == isNextOfKinComplete &&
        other.isBankDetailsComplete == isBankDetailsComplete &&
        other.isLoanDetailsComplete == isLoanDetailsComplete &&
        other.isArmBankDetailsComplete == isArmBankDetailsComplete;
  }

  @override
  int get hashCode =>
      isProfileComplete.hashCode ^
      isBusinessDetailsComplete.hashCode ^
      isNextOfKinComplete.hashCode ^
      isBankDetailsComplete.hashCode ^
      isLoanDetailsComplete.hashCode ^
      isArmBankDetailsComplete.hashCode;

  CompleteProfileState copyWith({
    bool? isProfileComplete,
    bool? isBusinessDetailsComplete,
    bool? isNextOfKinComplete,
    bool? isBankDetailsComplete,
    bool? isLoanDetailsComplete,
    bool? isArmBankDetailsComplete,
  }) {
    return CompleteProfileState(
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      isBusinessDetailsComplete:
          isBusinessDetailsComplete ?? this.isBusinessDetailsComplete,
      isNextOfKinComplete: isNextOfKinComplete ?? this.isNextOfKinComplete,
      isBankDetailsComplete:
          isBankDetailsComplete ?? this.isBankDetailsComplete,
      isLoanDetailsComplete:
          isLoanDetailsComplete ?? this.isLoanDetailsComplete,
      isArmBankDetailsComplete:
          isArmBankDetailsComplete ?? this.isArmBankDetailsComplete,
    );
  }
}
