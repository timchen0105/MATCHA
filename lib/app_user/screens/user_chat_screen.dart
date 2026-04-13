import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../core/theme/app_theme.dart';
import '../../state/matcha_controller.dart';
import '../widgets/user_widgets.dart';

class UserChatScreen extends ConsumerWidget {
  const UserChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MatchaAppState state = ref.watch(matchaControllerProvider);
    final MatchaController controller = ref.read(
      matchaControllerProvider.notifier,
    );
    final bool hasMoreScript = controller.hasMoreScriptedTurns;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
      child: Column(
        children: <Widget>[
          SectionCard(
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    hasMoreScript ? '快速回答可推進預設對話劇本' : '已完成預設對話，可觸發自動媒合',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: controller.advanceChatScript,
                  icon: const Icon(Icons.flash_on),
                  label: const Text('快速回答'),
                ),
              ],
            ),
          ),
          Expanded(
            child: SectionCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListView.builder(
                reverse: true,
                itemCount: state.chatMessages.length,
                itemBuilder: (BuildContext context, int index) {
                  final int reverseIndex =
                      state.chatMessages.length - 1 - index;
                  return ChatBubble(message: state.chatMessages[reverseIndex]);
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          SectionCard(
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: <Widget>[
                const Expanded(
                  child: TextField(
                    enabled: false,
                    decoration: InputDecoration(hintText: '說說你的狀況...'),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  onPressed: controller.advanceChatScript,
                  icon: const Icon(Icons.send),
                  style: IconButton.styleFrom(
                    backgroundColor: AppPalette.iris.withValues(alpha: 0.14),
                    foregroundColor: AppPalette.iris,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
