import "package:flutter/material.dart";

class BottomSheetScrollPin extends StatelessWidget {
  const BottomSheetScrollPin({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10.5),
      height: 6,
      width: 70,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFFD9D9D9),
      ),
    );
  }
}
