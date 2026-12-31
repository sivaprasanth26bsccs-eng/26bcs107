import '../models/research_paper.dart';
import '../models/topic.dart';
import '../models/venue_deadline.dart';
import 'academic_data_source.dart';

/// Placeholder adapter for live academic APIs (e.g., arXiv, Crossref, Semantic Scholar).
///
/// Swap into [ResearchRepository] when network access and API configuration are enabled.
class LiveAcademicAdapter implements AcademicDataSource {
  LiveAcademicAdapter({
    this.endpointBase = 'https://api.crossref.org',
    this.apiKey,
  });

  final String endpointBase;
  final String? apiKey;

  @override
  String get sourceName => 'Live Academic API ($endpointBase)';

  @override
  bool get isLive => true;

  @override
  Future<List<ResearchPaper>> fetchPapers({
    List<String> topicIds = const [],
    String query = '',
  }) async {
    throw UnsupportedError(
      'Live academic API fetching is not enabled in the offline student prototype. '
      'Use LocalSampleAcademicAdapter instead.',
    );
  }

  @override
  Future<List<Topic>> fetchTopics() async {
    throw UnsupportedError(
      'Live topic fetching is not enabled in the offline student prototype.',
    );
  }

  @override
  Future<List<VenueDeadline>> fetchDeadlines() async {
    throw UnsupportedError(
      'Live deadline fetching is not enabled in the offline student prototype.',
    );
  }
}
