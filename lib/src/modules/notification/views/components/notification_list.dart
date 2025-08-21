import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../invest/investment_screen/investment_screen.dart";
import "../../../loan/loan_detail/views/loan_detail_screen.dart";
import "../../model/notification_model.dart";
import "../../providers/notification_provider.dart";

class NotificationCard extends ConsumerStatefulWidget {
  final NotificationModel note;
  final VoidCallback? onTap;

  const NotificationCard({
    super.key,
    required this.note,
    this.onTap,
  });

  @override
  ConsumerState<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends ConsumerState<NotificationCard> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        // color: theme.cardColor,
        color: Color(0xFFF7F7FC),
        borderRadius: BorderRadius.circular(10),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.05),
        //     blurRadius: 4,
        //     offset: const Offset(0, 2),
        //   ),
        // ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // toggle expand
            setState(() => expanded = !expanded);

            if (!widget.note.read) {
              ref
                  .read(notificationProvider.notifier)
                  .markAsRead(widget.note.id);
            }

            // 🔹 if type = loan → go loan details
            if (widget.note.type?.toLowerCase() == "loan") {
              final loanId = widget.note.metadata?["loanId"];
              if (loanId != null) {
                context.push(LoanDetailScreen(id: loanId));
              } else {
                debugPrint("⚠️ Loan notification missing loanId in metadata");
              }
            } else if (widget.note.type?.toLowerCase() == "investment") {
              navigator.pushNamed(
                InvestmentDetailsScreen.routeName,
                arguments: {"id": widget.note.id},
              );
            }

            widget.onTap?.call();
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Content section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        widget.note.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: widget.note.read
                              ? FontWeight.w600
                              : FontWeight.w700,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Body/Description
                      Text(
                        widget.note.body,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.7),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                // Right section with time and indicator
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Time ago
                    // Unread indicator and chevron
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (!widget.note.read)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        const SizedBox(width: 4),
                        Icon(
                          expanded
                              ? Icons.keyboard_arrow_down
                              : Icons.chevron_right,
                          size: 20,
                          color: theme.colorScheme.onSurface.withOpacity(0.5),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _getTimeAgo(widget.note.timestamp),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      return 'Just now';
    }
  }
}
