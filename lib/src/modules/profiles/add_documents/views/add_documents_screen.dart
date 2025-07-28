import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../providers/add_documents_provider.dart";
import "components/add_business_docs.dart";
import "components/add_id_card.dart";
import "components/add_miscellanous_docs.dart";
import "components/add_personal_docs.dart";
import "components/other_docs_upload.dart";

class AddDocumentsScreen extends ConsumerStatefulWidget {
  static const routeName = "/add_documents";
  const AddDocumentsScreen({super.key});

  @override
  ConsumerState<AddDocumentsScreen> createState() => _AddDocumentsScreenState();
}

class _AddDocumentsScreenState extends ConsumerState<AddDocumentsScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(addDocumentsProvider).currentPage = 0;
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(addDocumentsProvider);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: const ProfileSetupAppBar(
          index: 0,
          text: "Add Documents",
          description: "Upload your documents for easy verification",
        ),
        bottomNavigationBar: BottomNavForButtons(
          child: AppElevatedButton(
            text: provider.currentPage == 4 ? "Submit" : "Next",
            onPressed: provider.onNext,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: (provider.currentPage + 1) / 5,
              ),
              Expanded(
                child: PageView(
                  controller: provider.pageController,
                  children: const [
                    AddIdCard(),
                    AddPersonalDocs(),
                    AddBusinessDocs(),
                    AddMiscellanousDocs(),
                    OtherDocsUpload(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
