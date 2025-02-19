import "package:dotted_border/dotted_border.dart";
import "package:flutter/material.dart";

class UploadDocButton extends StatelessWidget {
  const UploadDocButton({
    required this.label,
    required this.docType,
    super.key,
    this.onPressed,
  });

  final String label;
  final String docType;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(label),
          ),
          DottedBorder(
            dashPattern: const [4, 4],
            borderType: BorderType.RRect,
            color: const Color(0xFF8FD6BD),
            radius: const Radius.circular(6),
            padding: const EdgeInsets.all(1),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                color: Color(0xFFF3FBF9),
              ),
              child: Material(
                child: InkWell(
                  borderRadius: const BorderRadius.all(Radius.circular(6)),
                  onTap: onPressed,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(right: 16),
                          child: Icon(Icons.upload_file_outlined),
                        ),
                        Column(
                          children: [
                            const Text(
                              "Tap to Upload Document",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              docType,
                              style: textTheme.labelSmall?.copyWith(
                                color: const Color(0xFF98A2B3),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
