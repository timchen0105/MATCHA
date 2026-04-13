import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_gov/gov_shell.dart';
import 'app_user/user_shell.dart';
import 'core/shared_widgets.dart';
import 'core/theme/app_theme.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const _LensPickerScreen();
      },
    ),
    GoRoute(path: '/user', redirect: (_, _) => '/user/chat'),
    GoRoute(path: '/gov', redirect: (_, _) => '/gov/dashboard'),
    GoRoute(
      path: '/user/chat',
      builder: (BuildContext context, GoRouterState state) {
        return UserShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/user/notification',
      builder: (BuildContext context, GoRouterState state) {
        return UserShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/user/compass',
      builder: (BuildContext context, GoRouterState state) {
        return UserShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/user/coffee',
      builder: (BuildContext context, GoRouterState state) {
        return UserShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/user/profile',
      builder: (BuildContext context, GoRouterState state) {
        return UserShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/gov/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return GovShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/gov/community',
      builder: (BuildContext context, GoRouterState state) {
        return GovShell(location: state.uri.path);
      },
    ),
    GoRoute(
      path: '/gov/intervention',
      builder: (BuildContext context, GoRouterState state) {
        return GovShell(location: state.uri.path);
      },
    ),
  ],
);

class MatchaApp extends StatelessWidget {
  const MatchaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MATCHA Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: _router,
    );
  }
}

class _LensPickerScreen extends StatelessWidget {
  const _LensPickerScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MATCHA · 視角切換')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'MATCH with Agent',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  '讓 AI Agent 替你去社交，讓資源主動找到你',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
                const SizedBox(height: 22),
                LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final bool wide = constraints.maxWidth > 680;
                    final double width = wide
                        ? (constraints.maxWidth - 10) / 2
                        : constraints.maxWidth;
                    return Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: <Widget>[
                        SizedBox(
                          width: width,
                          child: _LensCard(
                            icon: Icons.phone_iphone,
                            title: '青年視角',
                            subtitle: '聊天、通知、羅盤、Coffee、我的檔案',
                            cta: '進入 User App',
                            onTap: () => context.go('/user/chat'),
                          ),
                        ),
                        SizedBox(
                          width: width,
                          child: _LensCard(
                            icon: Icons.dashboard_customize,
                            title: '政府視角',
                            subtitle: '社群頻道、介入列表、數據儀表板',
                            cta: '進入 Gov Dashboard',
                            onTap: () => context.go('/gov/dashboard'),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LensCard extends StatelessWidget {
  const _LensCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String cta;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 36),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(height: 1.45)),
          const SizedBox(height: 14),
          FilledButton(onPressed: onTap, child: Text(cta)),
        ],
      ),
    );
  }
}
