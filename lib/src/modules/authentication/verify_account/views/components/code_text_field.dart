import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/old_pin_text_field.dart";

class CodeTextField extends ConsumerWidget {
  const CodeTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Padding(
      padding: EdgeInsets.only(top: 8, bottom: 24),
      child: OldPinTextField(),
    );
  }
}
