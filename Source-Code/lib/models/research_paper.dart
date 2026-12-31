import 'author.dart';
import 'citation.dart';

enum PaperSourceType { peerReviewed, preprint, workshop, manualEntry }

enum ReadingStatus { toRead, reading, cited, archived }

/// Core domain model for an academic research paper.
class ResearchPaper {
  const ResearchPaper({
    required this.id,
    required this.title,
    required this.authors,
    required this.year,
    required this.venue,
    required this.topicIds,
    required this.abstractText,
    this.sourceType = PaperSourceType.preprint,
    this.readingStatus = ReadingStatus.toRead,
    this.readingProgress = 0.0,
    this.doi = '',
    this.arxivId = '',
    this.tags = const [],
    this.isSaved = false,
  });

  final String id;
  final String title;
  final List<Author> authors;
  final int year;
  final String venue;
  final List<String> topicIds;
  final String abstractText;
  final PaperSourceType sourceType;
  final ReadingStatus readingStatus;
  final double readingProgress;
  final String doi;
  final String arxivId;
  final List<String> tags;
  final bool isSaved;

  Citation toCitation() {
    final firstAuthor = authors.isNotEmpty
        ? authors.first.name.split(' ').last.toLowerCase()
        : 'paper';
    return Citation(
      paperId: id,
      citeKey: '$firstAuthor$year',
      authorsText: authors.map((a) => a.name).join(' and '),
      title: title,
      venue: venue,
      year: year,
      doi: doi,
      arxivId: arxivId,
    );
  }

  ResearchPaper copyWith({
    ReadingStatus? readingStatus,
    double? readingProgress,
    List<String>? tags,
    bool? isSaved,
  }) =>
      ResearchPaper(
        id: id,
        title: title,
        authors: authors,
        year: year,
        venue: venue,
        topicIds: topicIds,
        abstractText: abstractText,
        sourceType: sourceType,
        readingStatus: readingStatus ?? this.readingStatus,
        readingProgress: readingProgress ?? this.readingProgress,
        doi: doi,
        arxivId: arxivId,
        tags: tags ?? this.tags,
        isSaved: isSaved ?? this.isSaved,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'authors': authors.map((a) => a.toJson()).toList(),
        'year': year,
        'venue': venue,
        'topicIds': topicIds,
        'abstractText': abstractText,
        'sourceType': sourceType.name,
        'readingStatus': readingStatus.name,
        'readingProgress': readingProgress,
        'doi': doi,
        'arxivId': arxivId,
        'tags': tags,
        'isSaved': isSaved,
      };

  factory ResearchPaper.fromJson(Map<String, dynamic> json) => ResearchPaper(
        id: json['id'] as String,
        title: json['title'] as String,
        authors: (json['authors'] as List<dynamic>)
            .map((e) => Author.fromJson(e as Map<String, dynamic>))
            .toList(),
        year: json['year'] as int,
        venue: json['venue'] as String,
        topicIds: List<String>.from(json['topicIds'] as List<dynamic>),
        abstractText: json['abstractText'] as String,
        sourceType: PaperSourceType.values.firstWhere(
          (e) => e.name == json['sourceType'],
          orElse: () => PaperSourceType.preprint,
        ),
        readingStatus: ReadingStatus.values.firstWhere(
          (e) => e.name == json['readingStatus'],
          orElse: () => ReadingStatus.toRead,
        ),
        readingProgress: (json['readingProgress'] as num?)?.toDouble() ?? 0.0,
        doi: (json['doi'] as String?) ?? '',
        arxivId: (json['arxivId'] as String?) ?? '',
        tags: List<String>.from((json['tags'] as List<dynamic>?) ?? const []),
        isSaved: (json['isSaved'] as bool?) ?? false,
      );
}
