class Validator {
  Validator._();
  static final instance = Validator._();
  // factory Validator() => instance;

  final _reservedUsernames = <String>[
    "admin",
    "support",
    "root",
    "system",
    "japaflex",
  ];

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
    if (!isEmailValid) return "invalid email";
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

  bool _matchRegex({required String pattern, required String password}) =>
      RegExp(pattern).hasMatch(password);
}
