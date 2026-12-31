import 'package:flutter/material.dart';

import '../../models/home_section.dart';

/// Vibrant 2-column grid of scholarship & opportunity categories.
class ScholarshipCategoriesSection extends StatelessWidget {
  const ScholarshipCategoriesSection({
    super.key,
    required this.categories,
    required this.countFor,
    required this.onCategoryTap,
  });

  final List<ScholarshipCategoryItem> categories;
  final int Function(ScholarshipCategoryItem item) countFor;
  final void Function(ScholarshipCategoryItem item) onCategoryTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 112,
      ),
      itemBuilder: (context, index) {
        final item = categories[index];
        final count = countFor(item);
        return _CategoryGridCard(
          item: item,
          count: count,
          isDark: isDark,
          onTap: () => onCategoryTap(item),
        );
      },
    );
  }
}

class _CategoryGridCard extends StatelessWidget {
  const _CategoryGridCard({
    required this.item,
    required this.count,
    required this.isDark,
    required this.onTap,
  });

  final ScholarshipCategoryItem item;
  final int count;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final tint = isDark
        ? Color.lerp(item.accentColor, Colors.white, 0.28)!
        : item.accentColor;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                item.accentColor.withValues(alpha: isDark ? 0.16 : 0.08),
                scheme.surface,
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: item.accentColor.withValues(
                        alpha: isDark ? 0.28 : 0.14,
                      ),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(item.icon, size: 19, color: tint),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surface.withValues(alpha: isDark ? 0.65 : 0.85),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: Text(
                      '$count',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: tint,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
