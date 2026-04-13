import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/mock_data/mock_repository.dart';
import '../models/matcha_models.dart';

final Provider<MockRepository> mockRepositoryProvider =
    Provider<MockRepository>((Ref ref) => MockRepository());

final StateNotifierProvider<MatchaController, MatchaAppState>
matchaControllerProvider =
    StateNotifierProvider<MatchaController, MatchaAppState>(
      (Ref ref) => MatchaController(ref.watch(mockRepositoryProvider)),
    );

class MatchaAppState {
  const MatchaAppState({
    required this.profile,
    required this.chatMessages,
    required this.notifications,
    required this.pendingCompassPrompts,
    required this.coffeeStories,
    required this.interventionCases,
    required this.communityMessages,
    required this.dashboard,
    this.scriptedTurnIndex = 0,
    this.compassAnswered = 0,
    this.autoMatchTriggered = false,
    this.expandedCaseId,
  });

  final UserProfile profile;
  final List<ChatMessage> chatMessages;
  final List<ResourceMatch> notifications;
  final List<CompassPrompt> pendingCompassPrompts;
  final List<CoffeeChatStory> coffeeStories;
  final List<InterventionCase> interventionCases;
  final List<CommunityMessage> communityMessages;
  final DashboardSnapshot dashboard;
  final int scriptedTurnIndex;
  final int compassAnswered;
  final bool autoMatchTriggered;
  final String? expandedCaseId;

  static const Object _noValue = Object();

  MatchaAppState copyWith({
    UserProfile? profile,
    List<ChatMessage>? chatMessages,
    List<ResourceMatch>? notifications,
    List<CompassPrompt>? pendingCompassPrompts,
    List<CoffeeChatStory>? coffeeStories,
    List<InterventionCase>? interventionCases,
    List<CommunityMessage>? communityMessages,
    DashboardSnapshot? dashboard,
    int? scriptedTurnIndex,
    int? compassAnswered,
    bool? autoMatchTriggered,
    Object? expandedCaseId = _noValue,
  }) {
    return MatchaAppState(
      profile: profile ?? this.profile,
      chatMessages: chatMessages ?? this.chatMessages,
      notifications: notifications ?? this.notifications,
      pendingCompassPrompts:
          pendingCompassPrompts ?? this.pendingCompassPrompts,
      coffeeStories: coffeeStories ?? this.coffeeStories,
      interventionCases: interventionCases ?? this.interventionCases,
      communityMessages: communityMessages ?? this.communityMessages,
      dashboard: dashboard ?? this.dashboard,
      scriptedTurnIndex: scriptedTurnIndex ?? this.scriptedTurnIndex,
      compassAnswered: compassAnswered ?? this.compassAnswered,
      autoMatchTriggered: autoMatchTriggered ?? this.autoMatchTriggered,
      expandedCaseId: expandedCaseId == _noValue
          ? this.expandedCaseId
          : expandedCaseId as String?,
    );
  }
}

class MatchaController extends StateNotifier<MatchaAppState> {
  MatchaController(this._repository)
    : _scriptedTurns = _repository.getScriptedTurns(),
      super(
        MatchaAppState(
          profile: _repository.getInitialProfile(),
          chatMessages: _repository.getInitialChatMessages(),
          notifications: const <ResourceMatch>[],
          pendingCompassPrompts: _repository.getCompassPrompts(),
          coffeeStories: _repository.getCoffeeStories(),
          interventionCases: _repository.getInterventionCases(),
          communityMessages: _repository.getCommunityMessages(),
          dashboard: _repository.getDashboardSnapshot(),
        ),
      );

  final MockRepository _repository;
  final List<ScriptedTurn> _scriptedTurns;

  bool get hasMoreScriptedTurns =>
      state.scriptedTurnIndex < _scriptedTurns.length;

  void advanceChatScript() {
    if (!hasMoreScriptedTurns) {
      state = state.copyWith(
        chatMessages: <ChatMessage>[
          ...state.chatMessages,
          _systemMessage('預設對話已完成，點右上角魔術按鈕可模擬自動媒合。'),
        ],
      );
      return;
    }

    final ScriptedTurn turn = _scriptedTurns[state.scriptedTurnIndex];
    final List<ChatMessage> nextMessages = <ChatMessage>[
      ...state.chatMessages,
      _userMessage(turn.userLine),
      _agentMessage(turn.agentLine),
    ];

    state = state.copyWith(
      chatMessages: nextMessages,
      scriptedTurnIndex: state.scriptedTurnIndex + 1,
      profile: _applyProfileGain(state.profile, turn),
    );
  }

  void runMagicAutoMatch() {
    if (state.autoMatchTriggered) {
      state = state.copyWith(
        chatMessages: <ChatMessage>[
          ...state.chatMessages,
          _systemMessage('自動媒合已完成，請到通知頁查看最新結果。'),
        ],
      );
      return;
    }

    final List<ResourceMatch> pushed = _repository.getAutoMatchedResources();
    final Map<String, ResourceMatch> merged = <String, ResourceMatch>{
      for (final ResourceMatch item in state.notifications) item.id: item,
      for (final ResourceMatch item in pushed) item.id: item,
    };

    final Map<String, double> nextUnderstanding =
        Map<String, double>.from(state.profile.understandingLevels)
          ..update(
            '職涯方向',
            (double value) => _clamp01(value + 0.08),
            ifAbsent: () => 0.08,
          )
          ..update(
            '資源需求',
            (double value) => _clamp01(value + 0.12),
            ifAbsent: () => 0.12,
          )
          ..update(
            '限制條件',
            (double value) => _clamp01(value + 0.1),
            ifAbsent: () => 0.1,
          );

    state = state.copyWith(
      autoMatchTriggered: true,
      notifications: merged.values.toList(growable: false),
      profile: state.profile.copyWith(
        profileCompleteness: _clamp01(state.profile.profileCompleteness + 0.15),
        understandingLevels: nextUnderstanding,
      ),
      chatMessages: <ChatMessage>[
        ...state.chatMessages,
        _systemMessage('媒伴更新你的檔案，3 個資源已主動推送。'),
      ],
    );
  }

  void answerCompass({required bool positive}) {
    if (state.pendingCompassPrompts.isEmpty) {
      return;
    }

    final CompassPrompt prompt = state.pendingCompassPrompts.first;
    final List<CompassPrompt> remaining = state.pendingCompassPrompts
        .skip(1)
        .toList(growable: false);

    final Map<String, double> nextUnderstanding =
        Map<String, double>.from(state.profile.understandingLevels)..update(
          '職涯方向',
          (double value) => _clamp01(value + (positive ? 0.09 : 0.06)),
          ifAbsent: () => positive ? 0.09 : 0.06,
        );

    final Set<String> nextInterestTags = Set<String>.from(
      state.profile.interestTags,
    );
    if (positive && prompt.title.contains('出國')) {
      nextInterestTags.add('國際探索');
    }

    state = state.copyWith(
      pendingCompassPrompts: remaining,
      compassAnswered: state.compassAnswered + 1,
      profile: state.profile.copyWith(
        profileCompleteness: _clamp01(state.profile.profileCompleteness + 0.06),
        understandingLevels: nextUnderstanding,
        interestTags: nextInterestTags.toList(growable: false),
      ),
      chatMessages: <ChatMessage>[
        ...state.chatMessages,
        _systemMessage(
          '已記錄羅盤偏好：「${prompt.title}」→ ${positive ? '有在想' : '不考慮'}。',
        ),
      ],
    );
  }

  void selectCase(String? caseId) {
    state = state.copyWith(
      expandedCaseId: caseId == state.expandedCaseId ? null : caseId,
    );
  }

  void assignCase(String caseId, {String officer = '王承辦'}) {
    final List<InterventionCase> updated = state.interventionCases
        .map(
          (InterventionCase item) => item.id == caseId
              ? item.copyWith(assignee: officer, status: '承辦中')
              : item,
        )
        .toList(growable: false);

    state = state.copyWith(interventionCases: updated, expandedCaseId: caseId);
  }

  void markCaseDone(String caseId) {
    final List<InterventionCase> updated = state.interventionCases
        .map(
          (InterventionCase item) =>
              item.id == caseId ? item.copyWith(status: '已完成') : item,
        )
        .toList(growable: false);

    state = state.copyWith(interventionCases: updated);
  }

  ChatMessage _agentMessage(String text) {
    return ChatMessage(
      id: 'agent-${DateTime.now().microsecondsSinceEpoch}',
      role: ChatRole.agent,
      text: text,
      timestamp: DateTime.now(),
    );
  }

  ChatMessage _userMessage(String text) {
    return ChatMessage(
      id: 'user-${DateTime.now().microsecondsSinceEpoch}',
      role: ChatRole.user,
      text: text,
      timestamp: DateTime.now(),
    );
  }

  ChatMessage _systemMessage(String text) {
    return ChatMessage(
      id: 'sys-${DateTime.now().microsecondsSinceEpoch}',
      role: ChatRole.system,
      text: text,
      highlight: true,
      timestamp: DateTime.now(),
    );
  }

  UserProfile _applyProfileGain(UserProfile profile, ScriptedTurn turn) {
    final Set<String> backgrounds = Set<String>.from(profile.backgroundTags)
      ..addAll(turn.newBackgroundTags);
    final Set<String> interests = Set<String>.from(profile.interestTags)
      ..addAll(turn.newInterestTags);

    final Map<String, double> understanding = Map<String, double>.from(
      profile.understandingLevels,
    );

    for (final MapEntry<String, double> gain
        in turn.understandingGain.entries) {
      final double current = understanding[gain.key] ?? 0;
      understanding[gain.key] = _clamp01(current + gain.value);
    }

    return profile.copyWith(
      backgroundTags: backgrounds.toList(growable: false),
      interestTags: interests.toList(growable: false),
      understandingLevels: understanding,
      profileCompleteness: _clamp01(
        profile.profileCompleteness + turn.completenessGain,
      ),
    );
  }

  double _clamp01(double value) {
    if (value < 0) {
      return 0;
    }
    if (value > 1) {
      return 1;
    }
    return value;
  }
}
