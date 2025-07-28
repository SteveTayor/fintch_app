import "package:flutter/material.dart";

import "../../providers/loan_detail_data.dart";

class MoreActionsSection extends StatelessWidget {
  final List<MoreActionItem> actions;

  const MoreActionsSection({
    required this.actions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "More Actions",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...actions.map((action) => _MoreActionTile(action: action)),
          const Divider(height: 24),
        ],
      ),
    );
  }
}

// Individual action tile
class _MoreActionTile extends StatelessWidget {
  final MoreActionItem action;

  const _MoreActionTile({required this.action});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: action.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            if (action.icon != null) ...[
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: const Color(0xFFD9DBE9),
                  ),
                ),
                child: Icon(
                  action.icon,
                  size: 12,
                  color: const Color(0xFFD9DBE9),
                ),
              ),
              const SizedBox(width: 12),
            ],
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    action.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFFD9DBE9),
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Report an issue with this transaction",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF6E7191),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
