class UploadedDocument {
  const UploadedDocument({
    required this.id,
    required this.title,
    required this.fileName,
    required this.fileSizeLabel,
    required this.uploadedAt,
  });

  final String id;
  final String title;
  final String fileName;
  final String fileSizeLabel;
  final DateTime uploadedAt;
}
