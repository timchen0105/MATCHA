import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../core/theme/app_theme.dart';
import '../../models/matcha_models.dart';
import '../../state/matcha_controller.dart';

class UserCompassScreen extends ConsumerWidget {
  const UserCompassScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MatchaAppState state = ref.watch(matchaControllerProvider);
    final MatchaController controller = ref.read(
      matchaControllerProvider.notifier,
    );

    if (state.pendingCompassPrompts.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(12),
        children: const <Widget>[
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '職涯羅盤',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 10),
                Text('今天的偏好確認已完成。媒伴會用這些訊號調整推薦。'),
              ],
            ),
          ),
        ],
      );
    }

    final CompassPrompt prompt = state.pendingCompassPrompts.first;

    return ListView(
      padding: const EdgeInsets.all(12),
      children: <Widget>[
        SectionCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '⚡ agent 更新你的偏好',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 14),
              TagPill(
                label: prompt.tag,
                background: AppPalette.iris.withValues(alpha: 0.14),
                foreground: AppPalette.iris,
              ),
              const SizedBox(height: 14),
              Text(
                prompt.title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                prompt.description,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 28),
              Row(
                children: <Widget>[
                  const Expanded(child: Divider(height: 1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      '回答這個能讓推薦更精準 +${prompt.accuracyBoost}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppPalette.iris,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(height: 1)),
                ],
              ),
            ],
          ),
        ),
        Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => controller.answerCompass(positive: false),
                icon: const Icon(Icons.arrow_back),
                label: const Text('不考慮'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                onPressed: () => controller.answerCompass(positive: true),
                icon: const Icon(Icons.arrow_forward),
                label: const Text('有在想'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
