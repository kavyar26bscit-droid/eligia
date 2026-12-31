import 'package:flutter/material.dart';

import '../../data/home_sections.dart';

/// Interactive starter document readiness checklist sheet.
void showDocumentChecklistSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (context) => const _DocumentChecklistBody(),
  );
}

class _DocumentChecklistBody extends StatefulWidget {
  const _DocumentChecklistBody();

  @override
  State<_DocumentChecklistBody> createState() => _DocumentChecklistBodyState();
}

class _DocumentChecklistBodyState extends State<_DocumentChecklistBody> {
  final Set<String> _checked = {
    'Aadhaar / Government Photo ID',
    'Latest Semester Marksheet',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final items = HomeSectionsData.starterDocumentChecklist;
    final progress = items.isEmpty ? 0.0 : _checked.length / items.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Document Vault Checklist', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text(
            '${_checked.length} of ${items.length} essential documents ready',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: scheme.surfaceContainerHighest,
              color: scheme.secondary,
            ),
          ),
          const SizedBox(height: 14),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: items.length,
              itemBuilder: (context, index) {
                final doc = items[index];
                final isDone = _checked.contains(doc);
                return CheckboxListTile(
                  value: isDone,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    doc,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      color: isDone ? scheme.onSurfaceVariant : scheme.onSurface,
                    ),
                  ),
                  onChanged: (checked) {
                    setState(() {
                      if (checked ?? false) {
                        _checked.add(doc);
                      } else {
                        _checked.remove(doc);
                      }
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    );
  }
}
