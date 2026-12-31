import '../models/research_paper.dart';
import '../models/topic.dart';
import '../models/venue_deadline.dart';

/// Interchangeable contract for local/sample and live academic data sources.
abstract class AcademicDataSource {
  String get sourceName;
  bool get isLive;

  Future<List<ResearchPaper>> fetchPapers({
    List<String> topicIds = const [],
    String query = '',
  });

  Future<List<Topic>> fetchTopics();

  Future<List<VenueDeadline>> fetchDeadlines();
}
