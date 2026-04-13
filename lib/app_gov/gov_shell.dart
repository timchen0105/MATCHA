import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screens/gov_community_screen.dart';
import 'screens/gov_dashboard_screen.dart';
import 'screens/gov_intervention_screen.dart';

class GovShell extends StatelessWidget {
  const GovShell({super.key, required this.location});

  final String location;

  static const List<String> tabPaths = <String>[
    '/gov/dashboard',
    '/gov/community',
    '/gov/intervention',
  ];

  static const List<String> tabTitles = <String>['儀表板', '社群頻道', '介入列表'];

  static const List<Widget> pages = <Widget>[
    GovDashboardScreen(),
    GovCommunityScreen(),
    GovInterventionScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final int index = _indexFromLocation(location);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool wide = constraints.maxWidth >= 980;

        return Scaffold(
          appBar: AppBar(
            title: Text('政府視角 · ${tabTitles[index]}'),
            actions: <Widget>[
              TextButton(
                onPressed: () => context.go('/user/chat'),
                child: const Text('青年視角'),
              ),
              const SizedBox(width: 8),
            ],
          ),
          drawer: wide ? null : _GovDrawer(currentIndex: index),
          body: wide
              ? Row(
                  children: <Widget>[
                    NavigationRail(
                      selectedIndex: index,
                      onDestinationSelected: (int value) =>
                          context.go(tabPaths[value]),
                      labelType: NavigationRailLabelType.all,
                      destinations: const <NavigationRailDestination>[
                        NavigationRailDestination(
                          icon: Icon(Icons.analytics_outlined),
                          selectedIcon: Icon(Icons.analytics),
                          label: Text('儀表板'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.forum_outlined),
                          selectedIcon: Icon(Icons.forum),
                          label: Text('社群頻道'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.rule_folder_outlined),
                          selectedIcon: Icon(Icons.rule_folder),
                          label: Text('介入列表'),
                        ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: KeyedSubtree(
                          key: ValueKey<int>(index),
                          child: pages[index],
                        ),
                      ),
                    ),
                  ],
                )
              : pages[index],
        );
      },
    );
  }

  int _indexFromLocation(String value) {
    final int found = tabPaths.indexWhere(
      (String path) => value.startsWith(path),
    );
    return found >= 0 ? found : 0;
  }
}

class _GovDrawer extends StatelessWidget {
  const _GovDrawer({required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                '政府端導覽',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
            ...List<Widget>.generate(
              GovShell.tabTitles.length,
              (int index) => ListTile(
                selected: currentIndex == index,
                selectedTileColor: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.08),
                leading: Icon(
                  index == 0
                      ? Icons.analytics_outlined
                      : index == 1
                      ? Icons.forum_outlined
                      : Icons.rule_folder_outlined,
                ),
                title: Text(GovShell.tabTitles[index]),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go(GovShell.tabPaths[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
