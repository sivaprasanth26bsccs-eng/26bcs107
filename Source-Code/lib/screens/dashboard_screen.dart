import 'package:flutter/material.dart';

import '../models/research_paper.dart';
import '../models/topic.dart';
import '../models/venue_deadline.dart';
import '../state/radar_state.dart';

/// Main Research Radar dashboard displaying followed topics, recently discovered
/// papers, saved references, reading progress, and upcoming deadlines.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.state});

  final RadarState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final isLoading = state.papersState.isLoading ||
            state.topicsState.isLoading ||
            state.deadlinesState.isLoading;

        if (isLoading) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 12),
                Text('Loading Research Radar data...'),
              ],
            ),
          );
        }

        final followedTopics =
            state.topics.where((Topic t) => t.isFollowed).toList();
        final papers = state.papers;
        final savedPapers = papers.where((p) => p.isSaved).toList();
        final readPapers = papers
            .where((p) =>
                p.readingProgress >= 1.0 ||
                p.readingStatus == ReadingStatus.cited)
            .toList();
        final deadlines = state.deadlines;
        final now = DateTime.now();
        final overdueDeadlines =
            deadlines.where((d) => d.deadlineDate.isBefore(now)).toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SummaryRow(
              followedCount: followedTopics.length,
              discoveredCount: papers.length,
              savedCount: savedPapers.length,
              readCount: readPapers.length,
              overdueCount: overdueDeadlines.length,
            ),
            const SizedBox(height: 24),
            _SectionHeader(
              title: 'Followed Topics',
              subtitle: '${followedTopics.length} active topic(s)',
            ),
            const SizedBox(height: 8),
            if (followedTopics.isEmpty)
              const _EmptyStateCard(
                icon: Icons.label_outline,
                message: 'No topics followed yet. Follow topics to personalize discovery.',
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: followedTopics
                    .map(
                      (topic) => FilterChip(
                        label: Text(topic.name),
                        selected: topic.isFollowed,
                        onSelected: (_) => state.toggleTopicFollow(topic.id),
                      ),
                    )
                    .toList(),
              ),
            const SizedBox(height: 24),
            _SectionHeader(
              title: 'Recently Discovered Papers',
              subtitle: '${papers.length} paper(s) from ${state.activeAdapterName}',
            ),
            const SizedBox(height: 8),
            if (papers.isEmpty)
              const _EmptyStateCard(
                icon: Icons.article_outlined,
                message: 'No papers discovered yet. Pull to refresh or switch data source.',
              )
            else
              ...papers.map(
                (paper) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _PaperDashboardCard(
                    paper: paper,
                    onToggleSave: () => state.toggleSavePaper(paper.id),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            _SectionHeader(
              title: 'Saved References',
              subtitle: '${savedPapers.length} saved item(s)',
            ),
            const SizedBox(height: 8),
            if (savedPapers.isEmpty)
              const _EmptyStateCard(
                icon: Icons.bookmark_border,
                message: 'No saved references yet. Bookmark papers from discovery.',
              )
            else
              ...savedPapers.map(
                (paper) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      leading: const Icon(Icons.bookmark),
                      title: Text(paper.title),
                      subtitle: Text(
                        '${paper.venue} (${paper.year}) • ${(paper.readingProgress * 100).round()}% read',
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 24),
            _SectionHeader(
              title: 'Upcoming Deadlines',
              subtitle: '${deadlines.length} tracked venue(s)',
            ),
            const SizedBox(height: 8),
            if (deadlines.isEmpty)
              const _EmptyStateCard(
                icon: Icons.event_busy_outlined,
                message: 'No conference or journal deadlines tracked yet.',
              )
            else
              ...deadlines.map(
                (deadline) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _DeadlineDashboardCard(deadline: deadline, now: now),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.followedCount,
    required this.discoveredCount,
    required this.savedCount,
    required this.readCount,
    required this.overdueCount,
  });

  final int followedCount;
  final int discoveredCount;
  final int savedCount;
  final int readCount;
  final int overdueCount;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _StatChip(label: 'Topics', value: '$followedCount', color: scheme.primary),
        _StatChip(label: 'New', value: '$discoveredCount', color: scheme.secondary),
        _StatChip(label: 'Saved', value: '$savedCount', color: scheme.tertiary),
        _StatChip(label: 'Read', value: '$readCount', color: Colors.green),
        _StatChip(label: 'Overdue', value: '$overdueCount', color: scheme.error),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label: $value',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(width: 6),
              Text(label, style: Theme.of(context).textTheme.labelLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _PaperDashboardCard extends StatelessWidget {
  const _PaperDashboardCard({
    required this.paper,
    required this.onToggleSave,
  });

  final ResearchPaper paper;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isRead = paper.readingProgress >= 1.0 ||
        paper.readingStatus == ReadingStatus.cited;
    final badgeLabel = isRead
        ? 'READ'
        : paper.isSaved
            ? 'SAVED'
            : 'NEW';
    final badgeColor = isRead
        ? Colors.green
        : paper.isSaved
            ? scheme.tertiary
            : scheme.primary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Chip(
                  label: Text(badgeLabel),
                  labelStyle: TextStyle(
                    color: badgeColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
                const Spacer(),
                IconButton(
                  tooltip: paper.isSaved ? 'Remove bookmark' : 'Save reference',
                  icon: Icon(
                    paper.isSaved ? Icons.bookmark : Icons.bookmark_border,
                  ),
                  onPressed: onToggleSave,
                ),
              ],
            ),
            Text(paper.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              '${paper.authors.map((a) => a.name).join(', ')} • ${paper.venue} (${paper.year})',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: paper.readingProgress,
                    semanticsLabel: 'Reading progress',
                    semanticsValue: '${(paper.readingProgress * 100).round()}%',
                  ),
                ),
                const SizedBox(width: 8),
                Text('${(paper.readingProgress * 100).round()}%'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DeadlineDashboardCard extends StatelessWidget {
  const _DeadlineDashboardCard({
    required this.deadline,
    required this.now,
  });

  final VenueDeadline deadline;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final daysRemaining = deadline.deadlineDate.difference(now).inDays;
    final isOverdue = daysRemaining < 0;
    final statusLabel =
        isOverdue ? 'OVERDUE' : '${daysRemaining}d left';
    final statusColor = isOverdue ? scheme.error : scheme.primary;

    return Card(
      child: ListTile(
        leading: Icon(
          isOverdue ? Icons.warning_amber_rounded : Icons.event_outlined,
          color: statusColor,
        ),
        title: Text('${deadline.venueName} — ${deadline.track}'),
        subtitle: Text('${deadline.timezone} • ${deadline.source.name}'),
        trailing: Text(
          statusLabel,
          style: TextStyle(
            color: statusColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  const _EmptyStateCard({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}
