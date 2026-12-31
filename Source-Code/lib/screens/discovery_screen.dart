import 'package:flutter/material.dart';

import '../models/research_paper.dart';
import '../models/topic.dart';
import '../state/radar_state.dart';

enum DiscoverySort { newestFirst, oldestFirst, titleAZ }

/// Dedicated Paper Search & Topic-Following screen.
///
/// Includes keyword search, interactive topic chips, provenance filters,
/// sortable result cards, and honest metadata display (never implying
/// missing identifiers or dates).
class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({
    super.key,
    required this.state,
    required this.searchController,
  });

  final RadarState state;
  final TextEditingController searchController;

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> {
  bool _followedOnly = false;
  PaperSourceType? _sourceFilter;
  DiscoverySort _sort = DiscoverySort.newestFirst;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([widget.state, widget.searchController]),
      builder: (context, _) {
        final query = widget.searchController.text.trim().toLowerCase();
        final followedIds = widget.state.topics
            .where((t) => t.isFollowed)
            .map((t) => t.id)
            .toSet();

        final results = widget.state.papers.where((paper) {
          final matchesQuery = query.isEmpty ||
              paper.title.toLowerCase().contains(query) ||
              paper.abstractText.toLowerCase().contains(query) ||
              paper.venue.toLowerCase().contains(query) ||
              paper.authors.any((a) => a.name.toLowerCase().contains(query));
          final matchesFollowed = !_followedOnly ||
              paper.topicIds.any(followedIds.contains);
          final matchesSource =
              _sourceFilter == null || paper.sourceType == _sourceFilter;
          return matchesQuery && matchesFollowed && matchesSource;
        }).toList();

        switch (_sort) {
          case DiscoverySort.newestFirst:
            results.sort((a, b) => b.year.compareTo(a.year));
          case DiscoverySort.oldestFirst:
            results.sort((a, b) => a.year.compareTo(b.year));
          case DiscoverySort.titleAZ:
            results.sort(
              (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
            );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Semantics(
              label: 'Search papers by keyword, author, abstract, or venue',
              textField: true,
              child: TextField(
                controller: widget.searchController,
                decoration: InputDecoration(
                  labelText: 'Search papers',
                  hintText: 'Keyword, author, venue, or abstract...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: widget.searchController.text.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.clear),
                          onPressed: () => widget.searchController.clear(),
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Topics to Follow',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TopicFollowingScreen(state: widget.state),
                    ),
                  ),
                  child: const Text('Manage'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.state.topics
                  .map(
                    (Topic topic) => FilterChip(
                      label: Text(topic.name),
                      selected: topic.isFollowed,
                      onSelected: (_) =>
                          widget.state.toggleTopicFollow(topic.id),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            _FilterAndSortBar(
              followedOnly: _followedOnly,
              onFollowedOnlyChanged: (v) => setState(() => _followedOnly = v),
              sourceFilter: _sourceFilter,
              onSourceFilterChanged: (v) => setState(() => _sourceFilter = v),
              sort: _sort,
              onSortChanged: (v) => setState(() => _sort = v),
            ),
            const SizedBox(height: 16),
            Text(
              '${results.length} result(s) • ${widget.state.activeAdapterName}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            if (results.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'No matching papers. Adjust keywords, topics, or filters.',
                  ),
                ),
              )
            else
              ...results.map(
                (paper) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _DiscoveryPaperCard(
                    paper: paper,
                    onToggleSave: () => widget.state.toggleSavePaper(paper.id),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _FilterAndSortBar extends StatelessWidget {
  const _FilterAndSortBar({
    required this.followedOnly,
    required this.onFollowedOnlyChanged,
    required this.sourceFilter,
    required this.onSourceFilterChanged,
    required this.sort,
    required this.onSortChanged,
  });

  final bool followedOnly;
  final ValueChanged<bool> onFollowedOnlyChanged;
  final PaperSourceType? sourceFilter;
  final ValueChanged<PaperSourceType?> onSourceFilterChanged;
  final DiscoverySort sort;
  final ValueChanged<DiscoverySort> onSortChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        FilterChip(
          label: const Text('Followed only'),
          selected: followedOnly,
          onSelected: onFollowedOnlyChanged,
        ),
        DropdownButton<PaperSourceType?>(
          value: sourceFilter,
          hint: const Text('All sources'),
          onChanged: onSourceFilterChanged,
          items: const [
            DropdownMenuItem(value: null, child: Text('All sources')),
            DropdownMenuItem(
              value: PaperSourceType.peerReviewed,
              child: Text('Peer-reviewed'),
            ),
            DropdownMenuItem(
              value: PaperSourceType.preprint,
              child: Text('Preprint'),
            ),
            DropdownMenuItem(
              value: PaperSourceType.workshop,
              child: Text('Workshop'),
            ),
            DropdownMenuItem(
              value: PaperSourceType.manualEntry,
              child: Text('Manual entry'),
            ),
          ],
        ),
        DropdownButton<DiscoverySort>(
          value: sort,
          onChanged: (value) {
            if (value != null) onSortChanged(value);
          },
          items: const [
            DropdownMenuItem(
              value: DiscoverySort.newestFirst,
              child: Text('Sort: Newest'),
            ),
            DropdownMenuItem(
              value: DiscoverySort.oldestFirst,
              child: Text('Sort: Oldest'),
            ),
            DropdownMenuItem(
              value: DiscoverySort.titleAZ,
              child: Text('Sort: Title A–Z'),
            ),
          ],
        ),
      ],
    );
  }
}

class _DiscoveryPaperCard extends StatelessWidget {
  const _DiscoveryPaperCard({
    required this.paper,
    required this.onToggleSave,
  });

  final ResearchPaper paper;
  final VoidCallback onToggleSave;

  String _sourceLabel(PaperSourceType type) {
    switch (type) {
      case PaperSourceType.peerReviewed:
        return 'Peer-reviewed';
      case PaperSourceType.preprint:
        return 'Preprint';
      case PaperSourceType.workshop:
        return 'Workshop';
      case PaperSourceType.manualEntry:
        return 'Manual entry';
    }
  }

  @override
  Widget build(BuildContext context) {
    final authorsText = paper.authors.isNotEmpty
        ? paper.authors.map((a) => a.name).join(', ')
        : 'Authors unavailable';
    final venueText =
        paper.venue.trim().isNotEmpty ? paper.venue : 'Venue unavailable';
    final identifier = paper.doi.isNotEmpty
        ? 'DOI: ${paper.doi}'
        : paper.arxivId.isNotEmpty
            ? 'arXiv: ${paper.arxivId}'
            : null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    paper.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: paper.isSaved ? 'Remove from library' : 'Save paper',
                  icon: Icon(
                    paper.isSaved ? Icons.bookmark : Icons.bookmark_border,
                  ),
                  onPressed: onToggleSave,
                ),
              ],
            ),
            Text(authorsText, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Text(
              paper.abstractText.trim().isNotEmpty
                  ? paper.abstractText
                  : 'Abstract not provided by source.',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                Chip(
                  label: Text('${paper.year}'),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text(venueText),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text(_sourceLabel(paper.sourceType)),
                  visualDensity: VisualDensity.compact,
                ),
                if (identifier != null)
                  Chip(
                    label: Text(identifier),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Dedicated Topic-Following management screen.
class TopicFollowingScreen extends StatelessWidget {
  const TopicFollowingScreen({super.key, required this.state});

  final RadarState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(tooltip: 'Go back'),
        title: const Text('Followed Topics'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: state,
          builder: (context, _) => ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.topics.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final topic = state.topics[index];
              return Card(
                child: SwitchListTile(
                  title: Text(topic.name),
                  subtitle: Text(
                    topic.isFollowed ? 'Following in Discovery feed' : 'Not followed',
                  ),
                  value: topic.isFollowed,
                  onChanged: (_) => state.toggleTopicFollow(topic.id),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
