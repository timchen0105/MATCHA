import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../core/theme/app_theme.dart';
import '../../state/matcha_controller.dart';
import '../widgets/user_widgets.dart';

class UserProfileScreen extends ConsumerWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MatchaAppState state = ref.watch(matchaControllerProvider);
    final profile = state.profile;

    return ListView(
      padding: const EdgeInsets.all(12),
      children: <Widget>[
        ProfileSummaryCard(profile: profile),
        const SizedBox(height: 12),
        SectionCard(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '背景',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.backgroundTags
                    .map((String tag) => Chip(label: Text(tag)))
                    .toList(growable: false),
              ),
              const SizedBox(height: 14),
              const Text(
                '興趣與方向',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: profile.interestTags
                    .map(
                      (String tag) => Chip(
                        backgroundColor: AppPalette.iris.withValues(
                          alpha: 0.12,
                        ),
                        side: BorderSide.none,
                        label: Text(tag),
                      ),
                    )
                    .toList(growable: false),
              ),
            ],
          ),
        ),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '媒伴對你的理解程度',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 12),
              ...profile.understandingLevels.entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: LabelledProgressBar(
                    label: entry.key,
                    value: entry.value,
                    color: _metricColor(entry.key),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _metricColor(String key) {
    if (key.contains('職涯')) {
      return AppPalette.iris;
    }
    if (key.contains('資源')) {
      return AppPalette.mint;
    }
    return AppPalette.amber;
  }
}
