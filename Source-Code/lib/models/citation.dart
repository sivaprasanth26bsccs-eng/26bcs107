/// Represents a structured citation record for export (BibTeX / RIS).
class Citation {
  const Citation({
    required this.paperId,
    required this.citeKey,
    required this.authorsText,
    required this.title,
    required this.venue,
    required this.year,
    this.doi = '',
    this.arxivId = '',
  });

  final String paperId;
  final String citeKey;
  final String authorsText;
  final String title;
  final String venue;
  final int year;
  final String doi;
  final String arxivId;

  String toBibTex() {
    final buffer = StringBuffer()
      ..writeln('@article{$citeKey,')
      ..writeln('  title = {$title},')
      ..writeln('  author = {$authorsText},')
      ..writeln('  journal = {$venue},')
      ..writeln('  year = {$year},');
    if (doi.isNotEmpty) {
      buffer.writeln('  doi = {$doi},');
    }
    if (arxivId.isNotEmpty) {
      buffer.writeln('  eprint = {$arxivId},');
    }
    buffer.write('}');
    return buffer.toString();
  }

  Map<String, dynamic> toJson() => {
        'paperId': paperId,
        'citeKey': citeKey,
        'authorsText': authorsText,
        'title': title,
        'venue': venue,
        'year': year,
        'doi': doi,
        'arxivId': arxivId,
      };

  factory Citation.fromJson(Map<String, dynamic> json) => Citation(
        paperId: json['paperId'] as String,
        citeKey: json['citeKey'] as String,
        authorsText: json['authorsText'] as String,
        title: json['title'] as String,
        venue: json['venue'] as String,
        year: json['year'] as int,
        doi: (json['doi'] as String?) ?? '',
        arxivId: (json['arxivId'] as String?) ?? '',
      );
}
