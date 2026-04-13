import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../state/matcha_controller.dart';
import '../widgets/user_widgets.dart';

class UserNotificationScreen extends ConsumerWidget {
  const UserNotificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MatchaAppState state = ref.watch(matchaControllerProvider);

    return ListView(
      padding: const EdgeInsets.all(12),
      children: <Widget>[
        SectionCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '通知',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                '${state.notifications.length} 個資源主動找上你',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                '媒伴會依照你最新偏好，持續更新推播排序。',
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
        if (state.notifications.isEmpty)
          const SectionCard(child: Text('目前沒有新推播，先到聊天或羅盤補充偏好。'))
        else
          ...state.notifications.map(
            (resource) => ResourceMatchCard(match: resource),
          ),
      ],
    );
  }
}
