import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/add_documents_provider.dart";
import "document_title.dart";
import "upload_button.dart";

class AddIdCard extends ConsumerWidget {
  const AddIdCard({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(addDocumentsProvider);

    return Column(
      children: [
        const DocumentTitle("ID Card"),
        AppTextFieldDropdown(
          label: "What type of ID Card do you have?",
          hintText: "Select",
          value: provider.idType,
          items: const [
            "National ID",
            "International Passport",
            "Drivers License",
            "Voters Card",
          ],
          validator: Validator.instance.vaildateString,
          onChanged: provider.onIdTypeChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: AppTextField(
            label: "ID Number",
            hintText: switch (provider.idType) {
              "National ID" => "Enter your National ID Number",
              "International Passport" => "Enter the number on your passport",
              "Drivers License" => "Enter your Drivers License number",
              "Voters Card" => "Enter your PVC number",
              _ => "Enter the number on your ID Card",
            },
            keyboardType: TextInputType.text,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.done,
            validator: Validator.instance.vaildateString,
            controller: provider.idNumberCtrl,
          ),
        ),
        UploadButton(
          isFileAdded: provider.docs[DocTypeEnum.identityCard.name] != null,
          fileName: "Image of ID Card",
          docType: provider.imageDocType,
          onUpload: () => provider.onUploadDoc(DocTypeEnum.identityCard.name),
          onRemove: () => provider.onRemoveDoc(DocTypeEnum.identityCard.name),
        ),
      ],
    );
  }
}
