import 'package:flutter/material.dart';

/// Destination metadata shared between phone bottom bar and tablet rail.
class RadarDestination {
  const RadarDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.semanticLabel,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String semanticLabel;
}

/// Adaptive Material 3 scaffold that switches between:
/// - [NavigationBar] on compact phones (< 600dp)
/// - [NavigationRail] on tablets and wide windows (>= 600dp)
class ResponsiveNavScaffold extends StatelessWidget {
  const ResponsiveNavScaffold({
    super.key,
    required this.title,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
    this.actions,
    this.floatingActionButton,
  });

  final String title;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<RadarDestination> destinations;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  static const double tabletBreakpoint = 600;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isTabletOrWider = width >= tabletBreakpoint;

    final content = SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: body,
        ),
      ),
    );

    if (isTabletOrWider) {
      return Scaffold(
        appBar: AppBar(title: Text(title), actions: actions),
        floatingActionButton: floatingActionButton,
        body: Row(
          children: [
            Semantics(
              label: 'Primary navigation rail',
              container: true,
              child: NavigationRail(
                selectedIndex: currentIndex,
                onDestinationSelected: onDestinationSelected,
                destinations: destinations
                    .map(
                      (d) => NavigationRailDestination(
                        icon: Icon(d.icon, semanticLabel: d.semanticLabel),
                        selectedIcon: Icon(
                          d.selectedIcon,
                          semanticLabel: d.semanticLabel,
                        ),
                        label: Text(d.label),
                      ),
                    )
                    .toList(),
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(child: content),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      floatingActionButton: floatingActionButton,
      body: content,
      bottomNavigationBar: Semantics(
        label: 'Primary bottom navigation',
        container: true,
        child: NavigationBar(
          selectedIndex: currentIndex,
          onDestinationSelected: onDestinationSelected,
          destinations: destinations
              .map(
                (d) => NavigationDestination(
                  icon: Icon(d.icon, semanticLabel: d.semanticLabel),
                  selectedIcon: Icon(
                    d.selectedIcon,
                    semanticLabel: d.semanticLabel,
                  ),
                  label: d.label,
                  tooltip: d.semanticLabel,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
