import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../providers/guarantor_provider.dart";

class GuarantorsScreen extends ConsumerWidget {
  static const routeName = "/guarantors";
  const GuarantorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(globalProvider);
    final gp = ref.read(globalProvider.notifier);
    final provider = ref.read(guarantorProvider);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("Guarantors"),
        actions: [
          IconButton(
            onPressed: provider.onAddGuarantor,
            icon: const Icon(Icons.add_circle_outline_sharp),
          ),
        ],
      ),
      body: AppFutureBuilder(
        state: state.guarantors,
        loading: const Center(child: CircularProgressIndicator()),
        onRefreshOrTryAgain: gp.getGuarantors,
        empty: AppEmptyState(
          explanation: "You don't have any guarantors yet",
          onRefresh: gp.getGuarantors,
        ),
        onData: (guarantors) {
          return RefreshIndicator(
            onRefresh: gp.getGuarantors,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: guarantors.length,
              itemBuilder: (context, index) {
                var guarantor = guarantors[index];
                return ListTile(
                  title: Text(
                    "${guarantor.firstName} ${guarantor.lastName}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(guarantor.status),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    size: 18,
                  ),
                  onTap: () => provider.onGuarantorTapped(guarantor),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
