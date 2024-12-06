import "package:flutter/material.dart";

class BulletText extends StatelessWidget {
  const BulletText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          const Icon(
            Icons.check,
            color: Color(0xFF054B99),
            weight: 20,
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(text),
          ),
        ],
      ),
    );
  }
}
