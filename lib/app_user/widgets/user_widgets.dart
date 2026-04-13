import 'package:flutter/material.dart';

import '../../core/shared_widgets.dart';
import '../../core/theme/app_theme.dart';
import '../../models/matcha_models.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    if (message.role == ChatRole.system) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: TagPill(
            label: message.text,
            background: AppPalette.iris.withValues(alpha: 0.12),
            foreground: AppPalette.iris,
          ),
        ),
      );
    }

    final bool isUser = message.role == ChatRole.user;
    final Color bubbleColor = isUser
        ? AppPalette.iris.withValues(alpha: 0.15)
        : Colors.white;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppPalette.border),
        ),
        child: Text(message.text, style: const TextStyle(height: 1.45)),
      ),
    );
  }
}

class ResourceMatchCard extends StatelessWidget {
  const ResourceMatchCard({super.key, required this.match});

  final ResourceMatch match;

  @override
  Widget build(BuildContext context) {
    final Color accent = _categoryColor(match.category);
    final double ratio = match.matchScore.clamp(0, 1);

    return SectionCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              TagPill(
                label: match.category,
                background: accent.withValues(alpha: 0.15),
                foreground: accent,
              ),
              const Spacer(),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            match.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            match.description,
            style: const TextStyle(color: Colors.black87, height: 1.35),
          ),
          const SizedBox(height: 10),
          LabelledProgressBar(
            label: '符合度',
            value: ratio,
            valueLabel: '${(ratio * 100).round()}%',
            color: accent,
          ),
          const SizedBox(height: 8),
          Text(
            '摘要：${match.summary}',
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class CoffeeStoryCard extends StatelessWidget {
  const CoffeeStoryCard({super.key, required this.story});

  final CoffeeChatStory story;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  story.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TagPill(
                label: story.badge,
                background: AppPalette.iris.withValues(alpha: 0.14),
                foreground: AppPalette.iris,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            story.subtitle,
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          ...story.bullets.map(
            (String line) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Text(
                    '• ',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  Expanded(child: Text(line)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSummaryCard extends StatelessWidget {
  const ProfileSummaryCard({super.key, required this.profile});

  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              CircleAvatar(
                radius: 24,
                backgroundColor: AppPalette.iris.withValues(alpha: 0.16),
                child: Text(
                  profile.name.isEmpty ? '?' : profile.name.substring(0, 1),
                  style: const TextStyle(
                    color: AppPalette.iris,
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      profile.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '檔案完整度 ${(profile.profileCompleteness * 100).round()}%',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LabelledProgressBar(
            label: '整體檔案完整度',
            value: profile.profileCompleteness,
            color: AppPalette.iris,
          ),
        ],
      ),
    );
  }
}

Color _categoryColor(String category) {
  if (category.contains('實習')) {
    return AppPalette.iris;
  }
  if (category.contains('轉職')) {
    return AppPalette.mint;
  }
  if (category.contains('創業') || category.contains('探索')) {
    return AppPalette.amber;
  }
  return const Color(0xFF7B7B7B);
}
