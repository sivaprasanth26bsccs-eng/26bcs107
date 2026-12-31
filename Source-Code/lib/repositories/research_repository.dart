import '../models/research_paper.dart';
import '../models/topic.dart';
import '../models/venue_deadline.dart';
import 'academic_data_source.dart';

/// Coordinates an interchangeable [AcademicDataSource] adapter.
class ResearchRepository {
  ResearchRepository({required AcademicDataSource adapter})
      : _adapter = adapter;

  AcademicDataSource _adapter;

  AcademicDataSource get adapter => _adapter;

  void switchAdapter(AcademicDataSource newAdapter) {
    _adapter = newAdapter;
  }

  Future<List<ResearchPaper>> getPapers({
    List<String> topicIds = const [],
    String query = '',
  }) =>
      _adapter.fetchPapers(topicIds: topicIds, query: query);

  Future<List<Topic>> getTopics() => _adapter.fetchTopics();

  Future<List<VenueDeadline>> getDeadlines() => _adapter.fetchDeadlines();
}
