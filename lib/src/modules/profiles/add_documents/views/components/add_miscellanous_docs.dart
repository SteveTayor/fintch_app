import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../providers/add_documents_provider.dart";
import "document_title.dart";
import "upload_button.dart";

class AddMiscellanousDocs extends ConsumerWidget {
  const AddMiscellanousDocs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(addDocumentsProvider);

    return SingleChildScrollView(
      child: Column(
        children: [
          const DocumentTitle("Miscellanous"),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.seal.name] != null,
            fileName: "Seal",
            docType: provider.allDocType,
            onUpload: () => provider.onUploadDoc(DocTypeEnum.seal.name),
            onRemove: () => provider.onRemoveDoc(DocTypeEnum.seal.name),
          ),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.lpoFile.name] != null,
            fileName: "Ipo File",
            docType: provider.allDocType,
            onUpload: () => provider.onUploadDoc(
              DocTypeEnum.lpoFile.name,
              FileType.any,
            ),
            onRemove: () => provider.onRemoveDoc(DocTypeEnum.lpoFile.name),
          ),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.proformaFile.name] != null,
            fileName: "Proforma File",
            docType: provider.allDocType,
            onUpload: () => provider.onUploadDoc(DocTypeEnum.proformaFile.name),
            onRemove: () => provider.onRemoveDoc(DocTypeEnum.proformaFile.name),
          ),
          UploadButton(
            isFileAdded: provider.docs[DocTypeEnum.MERMAT.name] != null,
            fileName: "MERMAT",
            docType: provider.pdfDocType,
            onUpload: () => provider.onUploadDoc(
              DocTypeEnum.MERMAT.name,
              FileType.any,
            ),
            onRemove: () => provider.onRemoveDoc(DocTypeEnum.MERMAT.name),
          ),
        ],
      ),
    );
  }
}
