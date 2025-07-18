class Validator {
  Validator._();
  static final instance = Validator._();
  // factory Validator() => instance;

  final _reservedUsernames = <String>[
    "admin",
    "support",
    "root",
    "system",
  ];

  String? validateNigerianPhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return "Phone number is required";
    }

    value = value.replaceAll(RegExp(r"\s+|-"), "");

    if (value.length != 10) {
      return "Enter 10-digit phone number";
    }

    // Nigerian numbers typically start with 7, 8, or 9 after +234
    if (!RegExp(r"^[7-9][0-1][0-9]{8}$").hasMatch(value)) {
      return "Enter a valid Nigerian phone number";
    }

    return null;
  }

  String? validateBvn(String? value) {
    if (value == null || value.isEmpty) return "required";

    num? number = int.tryParse(value);
    if (number == null) return "input a valid BVN";

    if (value.length != 11) return "must be 11 digits";

    return null;
  }

  String? validateAccountNumber(String? value) {
    if (value == null || value.isEmpty) return "required";

    num? number = int.tryParse(value);
    if (number == null) return "input a valid account number";

    if (value.length != 10) return "must be 10 digits";

    return null;
  }

  String? validateNumber(String? value) {
    if (value == null || value.isEmpty) return "required";

    num? number = int.tryParse(value);
    if (number == null) return "must be a number";

    return null;
  }

  String? vaildateString(String? val) {
    if (val == null || val.isEmpty) return "required";
    return null;
  }

  String? vaildateAddress(String? val) {
    if (val == null || val.isEmpty) return "required";
    if (val.length < 5) return "not long enough";
    return null;
  }

  String? vaildateName(String? val) {
    if (val == null || val.isEmpty) return "required";
    if (val.length < 3) return "Input your name as it appears in your id";
    return null;
  }

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return "Username cannot be empty";
    }
    // Ensure username starts with a letter
    if (!RegExp(r"^[a-z]").hasMatch(value)) {
      return "Username must start with a letter";
    }
    if (value.length < 3) {
      return "Username must be at least 3 characters long";
    }
    if (_reservedUsernames.contains(value)) {
      return "This username is reserved";
    }
    if (value.endsWith(".")) {
      return "Username cannot end with a dot";
    }

    return null;
  }

  String? validateOtp(String? value) {
    if (value == null || value.isEmpty) return "";
    var code = int.tryParse(value);
    if (code == null) return "";
    if (value.length != 6) return "";
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "required";

    var emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    var isEmailValid = emailRegex.hasMatch(value);
    if (!isEmailValid) return "input a valid email";
    return null;
  }

  String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return "required";
    if (value != password) return "must be the same password";
    return null;
  }

  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) return "required";
    var hasUpperCase =
        _matchRegex(pattern: r"[A-Z]", password: password); // has upper case
    var hasLowerCase =
        _matchRegex(pattern: r"[a-z]", password: password); // has lower case
    var hasSymbol = _matchRegex(
      pattern: r"[!@#\$&*~,.;:_\^%\-=+'`\~]",
      password: password,
    ); // has symbol
    var hasNumber =
        _matchRegex(pattern: r"[0-9]", password: password); // has number
    var isLongEnough = _matchRegex(pattern: r".{8,}", password: password);

    if (!hasUpperCase) return "must contain an upper case character";
    if (!hasLowerCase) return "must contain a lower case character";
    if (!hasSymbol) return "must contain a special character";
    if (!hasNumber) return "must contain a number";
    if (!isLongEnough) return "must be at least 8 characters long";
    return null;
  }

  String? validateLoginPassword(String? password) {
    if (password == null || password.isEmpty) return "required";
    var hasUpperCase =
        _matchRegex(pattern: r"[A-Z]", password: password); // has upper case
    var hasLowerCase =
        _matchRegex(pattern: r"[a-z]", password: password); // has lower case
    var hasNumber =
        _matchRegex(pattern: r"[0-9]", password: password); // has number
    var isLongEnough = _matchRegex(pattern: r".{8,}", password: password);

    if (!hasUpperCase) return "must contain an upper case character";
    if (!hasLowerCase) return "must contain a lower case character";
    if (!hasNumber) return "must contain a number";
    if (!isLongEnough) return "must be at least 8 characters long";
    return null;
  }

  String? validateAmount(String? amount, double currentBalance) {
    if (amount == null || amount.isEmpty) return "required";

    amount = amount.replaceAll(",", "");

    var a = double.tryParse(amount);
    if (a == null) return "invalid amount";

    if (a < 50) return "the minimum amount is ₦50";

    if (a > currentBalance) return "You don't have up to that amount";

    return null;
  }

  bool _matchRegex({required String pattern, required String password}) =>
      RegExp(pattern).hasMatch(password);

  String? pin(String? value) {
    if (value == null || value.isEmpty) return "PIN is required";
    if (value.length != 4) return "PIN must be 4 digits";
    if (!RegExp(r"^\d{4}$").hasMatch(value)) return "PIN must be numeric";
    return null;
  }

  String? confirmPin(String? value, String pin) {
    if (value == null || value.isEmpty) return "Confirm PIN is required";
    if (value != pin) return "PINs do not match";
    return null;
  }
}
