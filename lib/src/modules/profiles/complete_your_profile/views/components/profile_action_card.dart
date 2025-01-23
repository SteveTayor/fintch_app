import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "status_chip.dart";

class ProfileActionCard extends StatelessWidget {
  const ProfileActionCard({
    required this.text,
    super.key,
    this.statusText,
    this.statusBackgroundColor,
    this.statusBorderColor,
    this.statusTextColor,
    this.onTap,
  });

  final String text;
  final String? statusText;
  final Color? statusBackgroundColor;
  final Color? statusBorderColor;
  final Color? statusTextColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)),
        color: Color(0xFFEFF0F6),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      text,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF4E4B66),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      StatusChip(
                        text: statusText,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
