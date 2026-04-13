import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../core/theme/app_theme.dart';
import '../../models/matcha_models.dart';
import '../../state/matcha_controller.dart';
import '../widgets/gov_widgets.dart';

class GovCommunityScreen extends ConsumerWidget {
  const GovCommunityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<CommunityMessage> messages = ref
        .watch(matchaControllerProvider)
        .communityMessages;

    const List<String> communityChannels = <String>[
      '全域廣播',
      '台北青年',
      '設計跨域',
      '文組轉職',
      '創業補助',
      '語言學習',
      '出國進修',
    ];

    const List<String> resourceChannels = <String>['勞動部資源', '台北市補助'];

    return Padding(
      padding: const EdgeInsets.all(12),
      child: SectionCard(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth > 900;

            if (!wide) {
              return _MessageFeed(
                messages: messages,
                topContent: _CompactChannelHeader(
                  communityChannels: communityChannels,
                  resourceChannels: resourceChannels,
                ),
              );
            }

            return Row(
              children: <Widget>[
                SizedBox(
                  width: 210,
                  child: _ChannelPanel(
                    communityChannels: communityChannels,
                    resourceChannels: resourceChannels,
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(child: _MessageFeed(messages: messages)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ChannelPanel extends StatelessWidget {
  const _ChannelPanel({
    required this.communityChannels,
    required this.resourceChannels,
  });

  final List<String> communityChannels;
  final List<String> resourceChannels;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            '社群頻道',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          const SizedBox(height: 8),
          ...communityChannels.map(
            (String item) => ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.tag, size: 18),
              title: Text(item),
              trailing: item == '台北青年'
                  ? const CircleAvatar(
                      radius: 10,
                      backgroundColor: AppPalette.iris,
                      child: Text(
                        '12',
                        style: TextStyle(color: Colors.white, fontSize: 11),
                      ),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '資源頻道',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          const SizedBox(height: 8),
          ...resourceChannels.map(
            (String item) => ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.tag, size: 18),
              title: Text(item),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactChannelHeader extends StatelessWidget {
  const _CompactChannelHeader({
    required this.communityChannels,
    required this.resourceChannels,
  });

  final List<String> communityChannels;
  final List<String> resourceChannels;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          '台北青年',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <String>[...communityChannels, ...resourceChannels]
                .map(
                  (String channel) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: TagPill(label: '# $channel'),
                  ),
                )
                .toList(growable: false),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _MessageFeed extends StatelessWidget {
  const _MessageFeed({required this.messages, this.topContent});

  final List<CommunityMessage> messages;
  final Widget? topContent;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      children: <Widget>[
        if (topContent != null) topContent!,
        const Text(
          '台北青年',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 2),
        const Text(
          '台北市青年使用者 agent 聚集地',
          style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        ...messages.map(
          (CommunityMessage item) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CircleAvatar(
                  radius: 18,
                  backgroundColor: AppPalette.iris.withValues(alpha: 0.12),
                  child: Text(
                    item.sender.substring(0, 1),
                    style: const TextStyle(
                      color: AppPalette.iris,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Text(
                            item.sender,
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(width: 6),
                          TagPill(
                            label: item.badge,
                            background: AppPalette.iris.withValues(alpha: 0.1),
                            foreground: AppPalette.iris,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            item.time,
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(item.content, style: const TextStyle(height: 1.45)),
                      if (item.hasBroadcast)
                        BroadcastCard(
                          title: item.broadcastTitle!,
                          body: item.broadcastBody!,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
