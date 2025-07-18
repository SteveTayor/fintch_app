import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/transfer_funds_provider.dart";

class NarrationTextField extends ConsumerWidget {
  const NarrationTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(transferFundsProvider);

    return AppTextField(
      label: "Add Narration",
      prefixIcon: const Padding(
        padding: EdgeInsets.only(left: 1),
        child: Icon(
          Icons.info,
          color: AppColors.primary,
        ),
      ),
      suffixIcon: GestureDetector(
        onTap: provider.onNarrationTapped,
        child: Padding(
          padding: const EdgeInsets.only(
            right: 16,
          ),
          child: AppSvgImage(
            AppAssets.narration,
            width: 20,
            height: 20,
          ),
        ),
      ),
      makeLabelBold: true,
      hintText: "Enter transaction narration",
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.done,
      validator: Validator.instance.vaildateString,
      controller: provider.narrationCtrl,
    );
  }
}
