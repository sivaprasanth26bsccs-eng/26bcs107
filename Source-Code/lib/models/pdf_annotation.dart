enum AnnotationType { highlight, note, bookmark }

/// Sidecar annotation stored separately from the original PDF file.
class PdfAnnotation {
  const PdfAnnotation({
    required this.id,
    required this.paperId,
    required this.pageNumber,
    required this.type,
    required this.content,
    required this.createdAt,
    this.excerpt = '',
  });

  final String id;
  final String paperId;
  final int pageNumber;
  final AnnotationType type;
  final String content;
  final String excerpt;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'paperId': paperId,
        'pageNumber': pageNumber,
        'type': type.name,
        'content': content,
        'excerpt': excerpt,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PdfAnnotation.fromJson(Map<String, dynamic> json) => PdfAnnotation(
        id: json['id'] as String,
        paperId: json['paperId'] as String,
        pageNumber: json['pageNumber'] as int,
        type: AnnotationType.values.firstWhere(
          (e) => e.name == json['type'],
          orElse: () => AnnotationType.note,
        ),
        content: json['content'] as String,
        excerpt: (json['excerpt'] as String?) ?? '',
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
