// ignore_for_file: lines_longer_than_80_chars

String errorCodes(String code) {
  return switch (code) {
    "email-already-in-use" =>
      "The email you provided is already in use by another Trader",
    "phone-number-already-exists" =>
      "The phone number you provided is already in use by another Trader",
    _ => "Something unexpected happened...\nPlease try again",
  };
}
