enum MediaType { none, image, video }

class ReportModel {
  final String id;
  final String description;
  final String? mediaPath; // Caminho do arquivo no celular
  final MediaType mediaType;
  final DateTime timestamp;

  ReportModel({
    required this.id,
    required this.description,
    this.mediaPath,
    this.mediaType = MediaType.none,
    required this.timestamp,
  });
}