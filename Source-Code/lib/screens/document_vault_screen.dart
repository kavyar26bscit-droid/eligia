import 'package:flutter/material.dart';

import '../data/home_sections.dart';
import '../state/eligia_state.dart';

class DocumentVaultScreen extends StatelessWidget {
  const DocumentVaultScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  Future<void> _showUploadDialog(BuildContext context) async {
    String selectedType = HomeSectionsData.starterDocumentChecklist.first;
    final fileController = TextEditingController(text: 'document_scan.pdf');

    final uploaded = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                4,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Upload Document',
                    style: Theme.of(ctx).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Files are stored securely on your device for quick scholarship applications.',
                    style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                          color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 16),
                  InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Document Type',
                      prefixIcon: Icon(Icons.description_outlined),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedType,
                        isExpanded: true,
                        items: HomeSectionsData.starterDocumentChecklist
                            .map(
                              (doc) => DropdownMenuItem<String>(
                                value: doc,
                                child: Text(
                                  doc,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setSheetState(() => selectedType = v);
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: fileController,
                    decoration: const InputDecoration(
                      labelText: 'File Name (PDF / JPG / PNG)',
                      prefixIcon: Icon(Icons.attach_file_rounded),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () {
                      final name = fileController.text.trim();
                      if (name.isEmpty) return;
                      state.uploadDocument(
                        title: selectedType,
                        fileName: name,
                      );
                      Navigator.of(ctx).pop(true);
                    },
                    icon: const Icon(Icons.cloud_upload_rounded),
                    label: const Text('Save to Secure Vault'),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(fileController.dispose);

    if ((uploaded ?? false) && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Document uploaded securely to your Vault.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final docs = state.uploadedDocuments;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Secure Document Vault'),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showUploadDialog(context),
            icon: const Icon(Icons.upload_file_rounded),
            label: const Text('Upload Document'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              Card(
                color: scheme.secondaryContainer.withValues(alpha: 0.65),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        color: scheme.onSecondaryContainer,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${docs.length} documents stored securely on-device for instant scholarship submission.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSecondaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (docs.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        Icon(
                          Icons.folder_open_rounded,
                          size: 48,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'No documents uploaded yet',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Tap Upload Document below to add your certificates.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...docs.map(
                  (doc) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: scheme.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.picture_as_pdf_rounded,
                            color: scheme.onPrimaryContainer,
                          ),
                        ),
                        title: Text(
                          doc.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          '${doc.fileName} · ${doc.fileSizeLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          tooltip: 'Remove document',
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            color: scheme.error,
                          ),
                          onPressed: () => state.removeDocument(doc.id),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
