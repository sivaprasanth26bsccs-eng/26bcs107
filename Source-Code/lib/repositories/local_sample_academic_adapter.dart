import '../models/author.dart';
import '../models/research_paper.dart';
import '../models/topic.dart';
import '../models/venue_deadline.dart';
import 'academic_data_source.dart';

/// Offline-first sample adapter used for the student prototype and tests.
class LocalSampleAcademicAdapter implements AcademicDataSource {
  @override
  String get sourceName => 'Local Sample Data';

  @override
  bool get isLive => false;

  static const List<Topic> _seedTopics = [
    Topic(id: 'llm', name: 'LLM Systems', isFollowed: true),
    Topic(id: 'edge', name: 'Edge AI', isFollowed: true),
    Topic(id: 'hci', name: 'HCI & Tools', isFollowed: false),
    Topic(id: 'sec', name: 'Security', isFollowed: false),
  ];

  static const List<ResearchPaper> _seedPapers = [
    ResearchPaper(
      id: 'p-1',
      title: 'Efficient On-Device Retrieval for Academic Reading Apps',
      authors: [
        Author(id: 'a-1', name: 'A. Sharma', affiliation: 'IISc'),
        Author(id: 'a-2', name: 'R. Nair', affiliation: 'KPRCAS'),
      ],
      year: 2026,
      venue: 'arXiv Preprint',
      topicIds: ['edge', 'llm'],
      abstractText:
          'We evaluate lightweight inverted-index retrieval for offline mobile research libraries under strict memory budgets.',
      sourceType: PaperSourceType.preprint,
      arxivId: '2612.01420',
      tags: ['offline', 'retrieval'],
      isSaved: true,
      readingStatus: ReadingStatus.reading,
      readingProgress: 0.45,
    ),
    ResearchPaper(
      id: 'p-2',
      title: 'Structured Sidecar Annotations for Non-Destructive PDF Study',
      authors: [
        Author(id: 'a-3', name: 'M. Patel', affiliation: 'IIT Madras'),
      ],
      year: 2025,
      venue: 'CHI Workshop',
      topicIds: ['hci'],
      abstractText:
          'A JSON-based overlay model that preserves original PDF files while supporting portable highlights and page notes.',
      sourceType: PaperSourceType.workshop,
      doi: '10.1145/example.2025.002',
      tags: ['pdf', 'annotations'],
    ),
    ResearchPaper(
      id: 'p-3',
      title: 'Verifying Citation Metadata Across Preprint and Peer-Reviewed Sources',
      authors: [
        Author(id: 'a-4', name: 'S. Kulkarni', affiliation: 'CMU'),
        Author(id: 'a-5', name: 'L. Chen', affiliation: 'NUS'),
      ],
      year: 2026,
      venue: 'ACL',
      topicIds: ['llm', 'sec'],
      abstractText:
          'Automated provenance labeling helps researchers distinguish unreviewed preprints from canonical DOI records.',
      sourceType: PaperSourceType.peerReviewed,
      doi: '10.18653/v1/2026.acl-long.101',
      tags: ['citations', 'provenance'],
      isSaved: true,
      readingStatus: ReadingStatus.cited,
      readingProgress: 1.0,
    ),
  ];

  static final List<VenueDeadline> _seedDeadlines = [
    VenueDeadline(
      id: 'd-1',
      venueName: 'NeurIPS 2027',
      track: 'Main Conference',
      deadlineDate: DateTime(2027, 5, 15),
      timezone: 'AoE (UTC-12)',
      status: SubmissionStatus.drafting,
      source: DeadlineSource.official,
    ),
    VenueDeadline(
      id: 'd-2',
      venueName: 'CHI 2027',
      track: 'Late-Breaking Work',
      deadlineDate: DateTime(2027, 1, 22),
      timezone: 'AoE (UTC-12)',
      status: SubmissionStatus.drafting,
      source: DeadlineSource.userEntered,
    ),
  ];

  @override
  Future<List<ResearchPaper>> fetchPapers({
    List<String> topicIds = const [],
    String query = '',
  }) async {
    final normalized = query.trim().toLowerCase();
    return _seedPapers.where((paper) {
      final matchesTopic =
          topicIds.isEmpty || paper.topicIds.any(topicIds.contains);
      final matchesQuery = normalized.isEmpty ||
          paper.title.toLowerCase().contains(normalized) ||
          paper.venue.toLowerCase().contains(normalized) ||
          paper.authors.any((a) => a.name.toLowerCase().contains(normalized));
      return matchesTopic && matchesQuery;
    }).toList();
  }

  @override
  Future<List<Topic>> fetchTopics() async => List<Topic>.from(_seedTopics);

  @override
  Future<List<VenueDeadline>> fetchDeadlines() async =>
      List<VenueDeadline>.from(_seedDeadlines);
}
