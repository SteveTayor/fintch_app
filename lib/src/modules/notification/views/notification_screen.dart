import "package:collection/collection.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../reuseable/components/app_bar_text.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../reuseable/utils/extensions/context_extension.dart";
import "../../../reuseable/utils/extensions/date_time_extension.dart";
import "../model/notification_model.dart";
import "../providers/notification_provider.dart";
import "components/notification_list.dart";

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationsProvider);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("NOTIFICATIONS"),
      ),
      body: AppFutureBuilder<List<NotificationModel>>(
        state: state,
        loading: const Center(child: CircularProgressIndicator()),
        empty: const Center(child: Text("No notifications yet.")),
        onData: (notes) {
          // Group by date header
          final groups = groupBy(
            notes,
            (n) => n.timestamp.toLocal().toIso8601String().split("T").first,
          );

          return ListView(
            children: [
              for (final date in groups.keys) ...[
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: Text(
                    DateTime.parse(date)
                        .formatDateForUser, // e.g. "MAR 12, 2025 WED"
                    style: context.textTheme.bodySmall,
                  ),
                ),
                ...groups[date]!.map((note) => NotificationCard(note: note)),
              ],
            ],
          );
        },
        onRefreshOrTryAgain: () => ref.refresh(notificationsProvider),
      ),
    );
  }
}
