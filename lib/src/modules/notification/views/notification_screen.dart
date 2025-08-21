import "package:collection/collection.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_bar_text.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/app_svg_image.dart";
import "../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../reuseable/components/inactivity_wrapper.dart";
import "../../../reuseable/utils/extensions/context_extension.dart";
import "../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../services/firebase/firebase_notification_service.dart";
import "../model/notification_model.dart";
import "../providers/notification_provider.dart";
import "components/notification_list.dart";

// class NotificationsScreen extends ConsumerWidget {
//   const NotificationsScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(notificationsProvider);

//     return AppScaffold(
//       appBar: AppBar(
//         leading: const AppBarBackButton(),
//         title: const AppBarText("NOTIFICATIONS"),
//       ),
//       body: AppFutureBuilder<List<NotificationModel>>(
//         state: state,
//         loading: const Center(child: CircularProgressIndicator()),
//         empty: const Center(child: Text("No notifications yet.")),
//         onData: (notes) {
//           // Group by date header
//           final groups = groupBy(
//             notes,
//             (n) => n.timestamp.toLocal().toIso8601String().split("T").first,
//           );

//           return ListView(
//             children: [
//               for (final date in groups.keys) ...[
//                 Padding(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//                   child: Text(
//                     DateTime.parse(date)
//                         .formatDateForUser, // e.g. "MAR 12, 2025 WED"
//                     style: context.textTheme.bodySmall,
//                   ),
//                 ),
//                 ...groups[date]!.map((note) => NotificationCard(note: note)),
//               ],
//             ],
//           );
//         },
//         onRefreshOrTryAgain: () => ref.refresh(notificationsProvider),
//       ),
//     );
//   }
// }

class NotificationsScreen extends ConsumerStatefulWidget {
  static const routeName = "/notification";
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      // call once when screen shows
      ref.read(notificationProvider.notifier).fetchNotifications(refresh: true);
      // or omit refresh if you want normal behavior:
      // ref.read(notificationProvider.notifier).fetchNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationProvider);
    final notifier = ref.read(notificationProvider.notifier);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("NOTIFICATIONS"),
          actions: [
            if (state.notifications.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  onPressed: notifier.onSupportPressed,
                  icon: AppSvgImage(
                    AppAssets.supportIcon,
                    color: AppColors.black,
                  ),
                ),
              ),
          ],
        ),
        body: Builder(
          builder: (context) {
            if (state.isLoading && state.notifications.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null) {
              return Center(child: Text(state.errorMessage!));
            }
            if (state.notifications.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notifications_none,
                      size: 64,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.4),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "No notifications yet! ",
                      style: context.textTheme.titleMedium,
                    ),
                    Text(
                      "Check back later ",
                      style: context.textTheme.titleMedium,
                    ),
                  ],
                ),
              );
            }

            // Group by date header
            final groups = groupBy(
              state.notifications,
              (n) => n.timestamp.toLocal().toIso8601String().split("T").first,
            );

            return RefreshIndicator(
              onRefresh: () async {
                await ref
                    .read(notificationProvider.notifier)
                    .fetchNotifications(refresh: true);
              },
              child: ListView(
                children: [
                  for (final date in groups.keys) ...[
                    const SizedBox(
                      height: 16,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 16),
                      child: Text(
                        formatDateHeader(
                          DateTime.parse(date),
                        ),
                        style: context.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF6E7191),
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ...groups[date]!.map(
                      (note) => NotificationCard(
                        note: note,
                        onTap: () {
                          ref
                              .read(notificationProvider.notifier)
                              .markAsRead(note.id);

                          // // Reuse firebase navigation logic
                          if (note.type != null && note.id != null) {
                            ref
                                .read(firebaseNotificationServiceProvider)
                                .handleMessage(note as RemoteMessage);
                          }
                        },
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // Format function
  String formatDateHeader(DateTime date) {
    final dayMonthYear =
        DateFormat("MMM d, yyyy").format(date).toUpperCase(); // MAR 12, 2025
    final weekday = DateFormat("EEE").format(date).toUpperCase(); // WED
    return "$dayMonthYear $weekday";
  }
}
