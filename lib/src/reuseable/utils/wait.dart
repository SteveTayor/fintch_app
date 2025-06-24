Future<void> wait([int milliseconds = 1000, void Function()? computation]) {
  return Future.delayed(
    Duration(milliseconds: milliseconds),
    computation,
  );
}
