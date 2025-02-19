import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/add_documents_provider.dart";
import "document_title.dart";
import "upload_button.dart";

class OtherDocsUpload extends ConsumerWidget {
  const OtherDocsUpload({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(addDocumentsProvider);

    return Column(
      children: [
        const DocumentTitle("Others"),
        AppTextField(
          label: "Other Document",
          hintText: "What type of document is this",
          keyboardType: TextInputType.text,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          validator: Validator.instance.vaildateString,
          controller: provider.otherDocCtrl,
        ),
        UploadButton(
          isFileAdded: provider.docs[DocTypeEnum.others.name] != null,
          fileName: "Other Docs",
          docType: provider.allDocType,
          onUpload: () => provider.onUploadDoc(DocTypeEnum.others.name),
          onRemove: () => provider.onRemoveDoc(DocTypeEnum.others.name),
        ),
      ],
    );
  }
}
