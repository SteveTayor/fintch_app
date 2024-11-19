Future<void> wait([int milliseconds = 1000]) {
  return Future.delayed(
    Duration(milliseconds: milliseconds),
  );
}
