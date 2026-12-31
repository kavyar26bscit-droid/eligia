import 'package:flutter/material.dart';

import '../../models/home_section.dart';

/// 4-tile quick-access action strip for frequent Eligia workflows.
class QuickAccessSection extends StatelessWidget {
  const QuickAccessSection({
    super.key,
    required this.items,
    required this.onItemTap,
  });

  final List<QuickAccessItem> items;
  final void Function(QuickAccessItem item) onItemTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: _QuickAccessTile(
              item: items[i],
              isDark: isDark,
              captionColor: scheme.onSurfaceVariant,
              onTap: () => onItemTap(items[i]),
            ),
          ),
        ],
      ],
    );
  }
}

class _QuickAccessTile extends StatelessWidget {
  const _QuickAccessTile({
    required this.item,
    required this.isDark,
    required this.captionColor,
    required this.onTap,
  });

  final QuickAccessItem item;
  final bool isDark;
  final Color captionColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item.accentColor.withValues(alpha: isDark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  item.icon,
                  color: isDark
                      ? Color.lerp(item.accentColor, Colors.white, 0.3)!
                      : item.accentColor,
                  size: 22,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: captionColor,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
