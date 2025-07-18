import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../providers/loan_history_provider.dart";

class LoanHistoryAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const LoanHistoryAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(loanHistoryProvider);
    final notifier = ref.read(loanHistoryProvider.notifier);

    return AppBar(
      leading: const AppBarBackButton(),
      centerTitle: true,
      title: const Text("Loan History"),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Column(
          children: [
            const Divider(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: AppTextField(
                controller: notifier.searchController,
                hintText: "Search loans...",
                onChanged: (value) => notifier.onSearchChanged(value!),
                suffixIcon: vm.searchTerm.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: notifier.onClearSearch,
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 100);
}
