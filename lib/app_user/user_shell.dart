import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/matcha_controller.dart';
import 'screens/user_chat_screen.dart';
import 'screens/user_coffee_chat_screen.dart';
import 'screens/user_compass_screen.dart';
import 'screens/user_notification_screen.dart';
import 'screens/user_profile_screen.dart';

class UserShell extends ConsumerWidget {
  const UserShell({super.key, required this.location});

  final String location;

  static const List<String> tabPaths = <String>[
    '/user/chat',
    '/user/notification',
    '/user/compass',
    '/user/coffee',
    '/user/profile',
  ];

  static const List<String> tabTitles = <String>[
    '聊天',
    '通知',
    '快速回答',
    'Coffee',
    '我的檔案',
  ];

  static const List<NavigationDestination>
  tabDestinations = <NavigationDestination>[
    NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: '聊天'),
    NavigationDestination(icon: Icon(Icons.notifications_none), label: '通知'),
    NavigationDestination(icon: Icon(Icons.filter_center_focus), label: '快速回答'),
    NavigationDestination(icon: Icon(Icons.coffee_outlined), label: 'Coffee'),
    NavigationDestination(icon: Icon(Icons.person_outline), label: '檔案'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int index = _indexFromLocation(location);
    final MatchaController controller = ref.read(
      matchaControllerProvider.notifier,
    );

    final List<Widget> pages = const <Widget>[
      UserChatScreen(),
      UserNotificationScreen(),
      UserCompassScreen(),
      UserCoffeeChatScreen(),
      UserProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('媒伴 · ${tabTitles[index]}'),
        actions: <Widget>[
          IconButton(
            tooltip: '魔術按鈕：模擬自動媒合',
            onPressed: () {
              controller.runMagicAutoMatch();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('已模擬 agent 完成對話並推送 3 筆資源。')),
              );
            },
            icon: const Icon(Icons.auto_awesome),
          ),
          TextButton(
            onPressed: () => context.go('/gov/dashboard'),
            child: const Text('政府視角'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: KeyedSubtree(key: ValueKey<int>(index), child: pages[index]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        destinations: tabDestinations,
        onDestinationSelected: (int value) => context.go(tabPaths[value]),
      ),
    );
  }

  int _indexFromLocation(String value) {
    final int found = tabPaths.indexWhere(
      (String path) => value.startsWith(path),
    );
    return found >= 0 ? found : 0;
  }
}
