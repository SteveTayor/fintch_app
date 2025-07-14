import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/app_scaffold.dart";
import "identity_verified_button.dart";
import "identity_verified_content_widget.dart";

class IdentityVerifiedScreen extends ConsumerWidget {
  static const routeName = "/identity_verified";
  const IdentityVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const AppScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: IdentityVerifiedContent(),
          ),
          IdentityVerifiedButton(),
          SizedBox(height: 70),
        ],
      ),
    );
  }
}
