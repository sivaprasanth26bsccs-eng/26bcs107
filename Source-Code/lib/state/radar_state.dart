import 'package:flutter/foundation.dart';

import '../models/async_state.dart';
import '../models/citation.dart';
import '../models/deadline_reminder.dart';
import '../models/pdf_annotation.dart';
import '../models/reading_list.dart';
import '../models/research_paper.dart';
import '../models/topic.dart';
import '../models/venue_deadline.dart';
import '../repositories/academic_data_source.dart';
import '../repositories/research_repository.dart';

/// Centralized app state separating domain entities and async states from UI.
class RadarState extends ChangeNotifier {
  RadarState({required ResearchRepository repository})
      : _repository = repository;

  final ResearchRepository _repository;

  AsyncState<List<ResearchPaper>> papersState =
      const AsyncState<List<ResearchPaper>>.idle();
  AsyncState<List<Topic>> topicsState = const AsyncState<List<Topic>>.idle();
  AsyncState<List<VenueDeadline>> deadlinesState =
      const AsyncState<List<VenueDeadline>>.idle();

  final List<ReadingList> readingLists = [];
  final List<PdfAnnotation> annotations = [];
  final List<DeadlineReminder> reminders = [];

  String get activeAdapterName => _repository.adapter.sourceName;
  bool get isUsingLiveAdapter => _repository.adapter.isLive;

  List<ResearchPaper> get papers => papersState.data ?? const [];
  List<Topic> get topics => topicsState.data ?? const [];
  List<VenueDeadline> get deadlines => deadlinesState.data ?? const [];
  List<Citation> get citations => papers.map((p) => p.toCitation()).toList();

  Future<void> loadAll() async {
    papersState = const AsyncState.loading();
    topicsState = const AsyncState.loading();
    deadlinesState = const AsyncState.loading();
    notifyListeners();

    try {
      final loadedTopics = await _repository.getTopics();
      final loadedPapers = await _repository.getPapers();
      final loadedDeadlines = await _repository.getDeadlines();

      topicsState = AsyncState.success(loadedTopics);
      papersState = AsyncState.success(loadedPapers);
      deadlinesState = AsyncState.success(loadedDeadlines);
    } catch (error) {
      final message = error.toString();
      topicsState = AsyncState.error(message);
      papersState = AsyncState.error(message);
      deadlinesState = AsyncState.error(message);
    }
    notifyListeners();
  }

  Future<void> switchAdapter(AcademicDataSource adapter) async {
    _repository.switchAdapter(adapter);
    await loadAll();
  }

  void toggleTopicFollow(String topicId) {
    final updated = topics
        .map((t) => t.id == topicId ? t.copyWith(isFollowed: !t.isFollowed) : t)
        .toList();
    topicsState = AsyncState.success(updated);
    notifyListeners();
  }

  void toggleSavePaper(String paperId) {
    final updated = papers
        .map((p) => p.id == paperId ? p.copyWith(isSaved: !p.isSaved) : p)
        .toList();
    papersState = AsyncState.success(updated);
    notifyListeners();
  }

  void updateReadingProgress(String paperId, double progress) {
    final clamped = progress.clamp(0.0, 1.0);
    final updated = papers
        .map((p) => p.id == paperId ? p.copyWith(readingProgress: clamped) : p)
        .toList();
    papersState = AsyncState.success(updated);
    notifyListeners();
  }

  void addAnnotation(PdfAnnotation annotation) {
    annotations.add(annotation);
    notifyListeners();
  }

  void addReadingList(ReadingList list) {
    readingLists.add(list);
    notifyListeners();
  }

  void toggleReminder(String deadlineId, {int daysBefore = 7}) {
    final index = reminders.indexWhere((r) => r.deadlineId == deadlineId);
    if (index == -1) {
      reminders.add(
        DeadlineReminder(
          id: 'rem-$deadlineId',
          deadlineId: deadlineId,
          daysBefore: daysBefore,
        ),
      );
    } else {
      final existing = reminders[index];
      reminders[index] = existing.copyWith(isEnabled: !existing.isEnabled);
    }
    notifyListeners();
  }
}
