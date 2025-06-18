import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../providers/add_documents_provider.dart";
import "document_title.dart";
import "upload_button.dart";

class AddPersonalDocs extends ConsumerWidget {
  const AddPersonalDocs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(addDocumentsProvider);

    return Column(
      children: [
        const DocumentTitle("Personal"),
        UploadButton(
          isFileAdded: provider.docs[DocTypeEnum.personalPhoto.name] != null,
          fileName: "Passport Photograph",
          docType: provider.imageDocType,
          onUpload: () => provider.onUploadDoc(DocTypeEnum.personalPhoto.name),
          onRemove: () => provider.onRemoveDoc(DocTypeEnum.personalPhoto.name),
        ),
        UploadButton(
          isFileAdded: provider.docs[DocTypeEnum.signature.name] != null,
          fileName: "Signature",
          docType: provider.imageDocType,
          onUpload: () => provider.onUploadDoc(DocTypeEnum.signature.name),
          onRemove: () => provider.onRemoveDoc(DocTypeEnum.signature.name),
        ),
        UploadButton(
          isFileAdded: provider.docs[DocTypeEnum.utilityBill.name] != null,
          fileName: "Utility Bill",
          docType: provider.imageDocType,
          onUpload: () => provider.onUploadDoc(DocTypeEnum.utilityBill.name),
          onRemove: () => provider.onRemoveDoc(DocTypeEnum.utilityBill.name),
        ),
      ],
    );
  }
}
