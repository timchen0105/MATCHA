import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../state/matcha_controller.dart';
import '../widgets/user_widgets.dart';

class UserCoffeeChatScreen extends ConsumerWidget {
  const UserCoffeeChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MatchaAppState state = ref.watch(matchaControllerProvider);

    return ListView(
      padding: const EdgeInsets.all(12),
      children: <Widget>[
        const SectionCard(
          margin: EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '最近的 chats',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 6),
              Text('Agent 代聊後彙整了與你背景相似的人生路徑。'),
            ],
          ),
        ),
        ...state.coffeeStories.map((story) => CoffeeStoryCard(story: story)),
        const SizedBox(height: 8),
        const Center(
          child: Text('查看更多 →', style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }
}
