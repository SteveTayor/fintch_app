import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../providers/add_documents_provider.dart";
import "document_title.dart";
import "upload_button.dart";

class AddBusinessDocs extends ConsumerWidget {
  const AddBusinessDocs({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(addDocumentsProvider);

    return SingleChildScrollView(
      child: Column(
        children: [
          const DocumentTitle("Business"),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.bankStatement.name] != null,
            fileName: "Bank Statement",
            docType: provider.pdfDocType,
            onUpload: () => provider.onUploadDoc(
              DocTypeEnum.bankStatement.name,
              FileType.any,
            ),
            onRemove: () =>
                provider.onRemoveDoc(DocTypeEnum.bankStatement.name),
          ),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.cac2.name] != null,
            fileName: "CAC 2",
            docType: provider.allDocType,
            onUpload: () => provider.onUploadDoc(DocTypeEnum.cac2.name),
            onRemove: () => provider.onRemoveDoc(DocTypeEnum.cac2.name),
          ),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.cac7.name] != null,
            fileName: "CAC 7",
            docType: provider.allDocType,
            onUpload: () => provider.onUploadDoc(DocTypeEnum.cac7.name),
            onRemove: () => provider.onRemoveDoc(DocTypeEnum.cac7.name),
          ),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.cacCertificate.name] != null,
            fileName: "CAC Certificate",
            docType: provider.allDocType,
            onUpload: () =>
                provider.onUploadDoc(DocTypeEnum.cacCertificate.name),
            onRemove: () =>
                provider.onRemoveDoc(DocTypeEnum.cacCertificate.name),
          ),
        ],
      ),
    );
  }
}
