import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "remove_doc_button.dart";
import "upload_doc_button.dart";

class UploadButton extends ConsumerWidget {
  const UploadButton({
    required this.isFileAdded,
    required this.fileName,
    required this.docType,
    required this.onUpload,
    required this.onRemove,
    super.key,
  });

  final bool isFileAdded;
  final String fileName;
  final String docType;
  final void Function() onUpload;
  final void Function() onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedCrossFade(
          duration: Durations.medium1,
          crossFadeState: isFileAdded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: UploadDocButton(
            docType: docType,
            label: fileName,
            onPressed: onUpload,
          ),
          secondChild: RemoveDocButton(
            label: fileName,
            onPressed: onRemove,
          ),
        ),
      ],
    );
  }
}
