import 'package:flutter/material.dart';

import 'repositories/local_sample_academic_adapter.dart';
import 'repositories/research_repository.dart';
import 'screens/dashboard_screen.dart';
import 'screens/discovery_screen.dart' as discovery;
import 'screens/section_screens.dart';
import 'state/radar_state.dart';
import 'theme/app_theme.dart';
import 'widgets/responsive_nav_scaffold.dart';

/// Root widget for Research Radar with accessible navigation and preserved
/// search/draft state across Dashboard, Discovery, Library, Deadlines,
/// Reading Lists, PDF Reader, Citations, and Settings.
class ResearchRadarApp extends StatefulWidget {
  const ResearchRadarApp({super.key});

  @override
  State<ResearchRadarApp> createState() => _ResearchRadarAppState();
}

class _ResearchRadarAppState extends State<ResearchRadarApp> {
  late final RadarState _state;
  late final TextEditingController _discoverySearchController;
  late final TextEditingController _readingListDraftController;
  late final TextEditingController _annotationDraftController;
  int _currentIndex = 0;

  static const List<RadarDestination> _destinations = [
    RadarDestination(
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
      semanticLabel: 'Open Dashboard',
    ),
    RadarDestination(
      label: 'Discovery',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore,
      semanticLabel: 'Open Paper Discovery',
    ),
    RadarDestination(
      label: 'Library',
      icon: Icons.library_books_outlined,
      selectedIcon: Icons.library_books,
      semanticLabel: 'Open Reference Library',
    ),
    RadarDestination(
      label: 'Deadlines',
      icon: Icons.event_outlined,
      selectedIcon: Icons.event,
      semanticLabel: 'Open Venue Deadlines',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _state = RadarState(
      repository: ResearchRepository(adapter: LocalSampleAcademicAdapter()),
    )..loadAll();
    _discoverySearchController = TextEditingController();
    _readingListDraftController = TextEditingController();
    _annotationDraftController = TextEditingController();
  }

  @override
  void dispose() {
    _discoverySearchController.dispose();
    _readingListDraftController.dispose();
    _annotationDraftController.dispose();
    _state.dispose();
    super.dispose();
  }

  void _openSecondary(BuildContext context, String title, Widget child) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SecondaryPage(title: title, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Research Radar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: Builder(
        builder: (context) => ResponsiveNavScaffold(
          title: 'Research Radar',
          currentIndex: _currentIndex,
          onDestinationSelected: (index) => setState(() => _currentIndex = index),
          destinations: _destinations,
          actions: [
            PopupMenuButton<String>(
              tooltip: 'More sections',
              icon: const Icon(Icons.menu),
              onSelected: (value) {
                switch (value) {
                  case 'lists':
                    _openSecondary(
                      context,
                      'Reading Lists',
                      ReadingListsScreen(
                        state: _state,
                        draftController: _readingListDraftController,
                      ),
                    );
                  case 'reader':
                    _openSecondary(
                      context,
                      'PDF Reader',
                      PdfReaderScreen(
                        state: _state,
                        noteDraftController: _annotationDraftController,
                      ),
                    );
                  case 'citations':
                    _openSecondary(
                      context,
                      'Citations',
                      CitationsScreen(state: _state),
                    );
                  case 'settings':
                    _openSecondary(
                      context,
                      'Settings',
                      SettingsScreen(state: _state),
                    );
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'lists',
                  child: ListTile(
                    leading: Icon(Icons.playlist_play),
                    title: Text('Reading Lists'),
                  ),
                ),
                PopupMenuItem(
                  value: 'reader',
                  child: ListTile(
                    leading: Icon(Icons.picture_as_pdf_outlined),
                    title: Text('PDF Reader'),
                  ),
                ),
                PopupMenuItem(
                  value: 'citations',
                  child: ListTile(
                    leading: Icon(Icons.format_quote_outlined),
                    title: Text('Citations'),
                  ),
                ),
                PopupMenuItem(
                  value: 'settings',
                  child: ListTile(
                    leading: Icon(Icons.settings_outlined),
                    title: Text('Settings'),
                  ),
                ),
              ],
            ),
          ],
          body: IndexedStack(
            index: _currentIndex,
            children: [
              DashboardScreen(state: _state),
              discovery.DiscoveryScreen(
                state: _state,
                searchController: _discoverySearchController,
              ),
              LibraryScreen(state: _state),
              DeadlinesScreen(state: _state),
            ],
          ),
        ),
      ),
    );
  }
}
