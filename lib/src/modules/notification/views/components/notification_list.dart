import "package:flutter/material.dart";

import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../model/notification_model.dart";

class NotificationCard extends StatelessWidget {
  final NotificationModel note;
  final VoidCallback? onTap;

  const NotificationCard({super.key, required this.note, this.onTap});

  @override
  Widget build(BuildContext context) {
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
        onExpansionChanged: (_) {
          if (!note.read) {
            // ref.read(apiServiceProvider).markNotificationRead(note.id);
          }
        },
      ),
    );
  }
}
