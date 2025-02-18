import "package:flutter/material.dart";

import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "status_chip.dart";

class ProfileActionCard extends StatelessWidget {
  const ProfileActionCard({
    required this.text,
    required this.isCompleted,
    super.key,
    this.onTap,
  });

  final String text;
  final bool isCompleted;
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
                  child: StatusChip(
                    borderColor: isCompleted ? const Color(0xFF8ADBC6) : null,
                    backgroundColor:
                        isCompleted ? const Color(0xFFEBF9F6) : null,
                    textColor: isCompleted ? const Color(0xFF00BA88) : null,
                    text: isCompleted ? "Done" : "Pending",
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
