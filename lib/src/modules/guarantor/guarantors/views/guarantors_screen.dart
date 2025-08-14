import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../providers/guarantor_provider.dart";
import "components/guarantor_emptystate_illustration_state.dart";

class GuarantorsScreen extends ConsumerWidget {
  static const routeName = "/guarantors";
  const GuarantorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(globalProvider);
    final gp = ref.read(globalProvider.notifier);
    final provider = ref.read(guarantorProvider);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          title: const AppBarText("Guarantors"),
          leading: const SizedBox(),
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
          empty: GuarantorsEmptyStateWithIllustration(
            onAddGuarantor: provider.onAddGuarantor,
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
          onRefreshOrTryAgain: gp.getGuarantors,
        ),
      ),
    );
  }
}
