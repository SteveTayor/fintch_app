import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../model/notification_model.dart";
import "../../providers/notification_provider.dart";

class NotificationCard extends ConsumerWidget {
  final NotificationModel note;
  final VoidCallback? onTap;

  const NotificationCard({
    super.key,
    required this.note,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ExpansionTile(
        key: ValueKey(note.id),
        title: Text(
          note.title,
          style: TextStyle(
            fontWeight: note.read ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${note.timestamp.formatDateForUser} • ${note.timestamp.formatTimeForUser}',
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(note.body),
          ),
        ],
        onExpansionChanged: (expanded) {
          if (expanded && !note.read) {
            // use provider to mark as read
            ref.read(notificationProvider.notifier).markAsRead(note.id);
          }
        },
      ),
    );
  }
}
