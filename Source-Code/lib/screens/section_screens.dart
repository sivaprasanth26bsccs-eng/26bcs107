import 'package:flutter/material.dart';

import '../models/research_paper.dart';
import '../state/radar_state.dart';

/// Discovery screen with preserved search query and topic filtering.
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
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([widget.state, widget.searchController]),
      builder: (context, _) {
        final query = widget.searchController.text.trim().toLowerCase();
        final filtered = widget.state.papers.where((p) {
          if (query.isEmpty) return true;
          return p.title.toLowerCase().contains(query) ||
              p.venue.toLowerCase().contains(query) ||
              p.authors.any((a) => a.name.toLowerCase().contains(query));
        }).toList();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Semantics(
              label: 'Search papers by title, author, or venue',
              textField: true,
              child: TextField(
                controller: widget.searchController,
                decoration: const InputDecoration(
                  labelText: 'Search papers',
                  hintText: 'Title, author, or venue...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.state.topics
                  .map(
                    (t) => FilterChip(
                      label: Text(t.name),
                      selected: t.isFollowed,
                      onSelected: (_) => widget.state.toggleTopicFollow(t.id),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            if (filtered.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No matching papers found.'),
                ),
              )
            else
              ...filtered.map(
                (paper) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      title: Text(paper.title),
                      subtitle: Text('${paper.venue} (${paper.year})'),
                      trailing: IconButton(
                        tooltip: paper.isSaved ? 'Unsave' : 'Save reference',
                        icon: Icon(
                          paper.isSaved ? Icons.bookmark : Icons.bookmark_border,
                        ),
                        onPressed: () => widget.state.toggleSavePaper(paper.id),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Library screen showing saved references.
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key, required this.state});

  final RadarState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final saved = state.papers.where((p) => p.isSaved).toList();
        if (saved.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('Your library is empty. Save papers from Discovery.'),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: saved.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final paper = saved[index];
            return Card(
              child: ListTile(
                title: Text(paper.title),
                subtitle: Text(
                  '${paper.authors.map((a) => a.name).join(', ')} • ${paper.readingStatus.name}',
                ),
                trailing: Text('${(paper.readingProgress * 100).round()}%'),
              ),
            );
          },
        );
      },
    );
  }
}

/// Deadlines screen showing conference and journal dates with reminder toggles.
class DeadlinesScreen extends StatelessWidget {
  const DeadlinesScreen({super.key, required this.state});

  final RadarState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final deadlines = state.deadlines;
        if (deadlines.isEmpty) {
          return const Center(child: Text('No deadlines tracked yet.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: deadlines.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final d = deadlines[index];
            final hasReminder = state.reminders
                .any((r) => r.deadlineId == d.id && r.isEnabled);
            return Card(
              child: SwitchListTile(
                title: Text('${d.venueName} — ${d.track}'),
                subtitle: Text(
                  '${d.deadlineDate.toIso8601String().split('T').first} • ${d.timezone}',
                ),
                value: hasReminder,
                onChanged: (_) => state.toggleReminder(d.id),
                secondary: Icon(
                  hasReminder
                      ? Icons.notifications_active
                      : Icons.notifications_none,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Secondary screen wrapper with clear accessible back navigation.
class SecondaryPage extends StatelessWidget {
  const SecondaryPage({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(tooltip: 'Go back'),
        title: Text(title),
      ),
      body: SafeArea(child: child),
    );
  }
}

/// Reading lists screen with preserved draft name controller.
class ReadingListsScreen extends StatelessWidget {
  const ReadingListsScreen({
    super.key,
    required this.state,
    required this.draftController,
  });

  final RadarState state;
  final TextEditingController draftController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: draftController,
            decoration: const InputDecoration(
              labelText: 'Draft reading list name',
              hintText: 'e.g., Literature Review',
            ),
          ),
          const SizedBox(height: 16),
          if (state.readingLists.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No reading lists yet. Your draft name is preserved.'),
              ),
            )
          else
            ...state.readingLists.map(
              (list) => Card(
                child: ListTile(
                  title: Text(list.name),
                  subtitle: Text('${list.paperIds.length} paper(s)'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// PDF Reader & annotation screen with preserved draft note controller.
class PdfReaderScreen extends StatelessWidget {
  const PdfReaderScreen({
    super.key,
    required this.state,
    required this.noteDraftController,
  });

  final RadarState state;
  final TextEditingController noteDraftController;

  @override
  Widget build(BuildContext context) {
    final ResearchPaper? firstPaper =
        state.papers.isNotEmpty ? state.papers.first : null;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              firstPaper != null
                  ? 'Viewing: ${firstPaper.title}'
                  : 'No paper selected yet.',
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: noteDraftController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Sidecar annotation draft',
            hintText: 'Draft notes are preserved when navigating back...',
          ),
        ),
      ],
    );
  }
}

/// Citations screen displaying BibTeX preview.
class CitationsScreen extends StatelessWidget {
  const CitationsScreen({super.key, required this.state});

  final RadarState state;

  @override
  Widget build(BuildContext context) {
    final citations = state.citations;
    if (citations.isEmpty) {
      return const Center(child: Text('No citations available yet.'));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: citations.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) => Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: SelectableText(citations[index].toBibTex()),
        ),
      ),
    );
  }
}

/// Settings screen showing active data adapter status.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.state});

  final RadarState state;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.storage_outlined),
            title: const Text('Data Source Adapter'),
            subtitle: Text(state.activeAdapterName),
          ),
        ),
        const SizedBox(height: 10),
        const Card(
          child: ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text('Privacy & Local Ownership'),
            subtitle: Text('All notes, lists, and citations stay on this device.'),
          ),
        ),
      ],
    );
  }
}
