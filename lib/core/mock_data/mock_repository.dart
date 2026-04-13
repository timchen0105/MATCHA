import 'package:flutter/material.dart';

import '../../models/matcha_models.dart';

class MockRepository {
  UserProfile getInitialProfile() {
    return const UserProfile(
      name: '林小雅',
      backgroundTags: <String>['中文系畢業', '台北大安區', '應屆'],
      interestTags: <String>['視覺設計', '品牌設計', '排版'],
      understandingLevels: <String, double>{
        '職涯方向': 0.72,
        '資源需求': 0.46,
        '限制條件': 0.24,
      },
      profileCompleteness: 0.64,
    );
  }

  List<ChatMessage> getInitialChatMessages() {
    final DateTime now = DateTime.now();
    return <ChatMessage>[
      ChatMessage(
        id: 'msg-1',
        role: ChatRole.agent,
        text: '嗨！我是你的媒伴。先聊聊吧，你現在大概是什麼狀態？',
        timestamp: now.subtract(const Duration(minutes: 6)),
      ),
      ChatMessage(
        id: 'msg-2',
        role: ChatRole.user,
        text: '剛畢業，讀中文系，想跨去做設計，但不知道從哪裡開始。',
        timestamp: now.subtract(const Duration(minutes: 5)),
      ),
      ChatMessage(
        id: 'msg-3',
        role: ChatRole.agent,
        text: '聽起來你對設計有感覺。你說的設計比較偏視覺、產品，還是品牌？',
        timestamp: now.subtract(const Duration(minutes: 4)),
      ),
      ChatMessage(
        id: 'msg-4',
        role: ChatRole.user,
        text: '視覺和品牌吧，喜歡排版那種東西。',
        timestamp: now.subtract(const Duration(minutes: 3)),
      ),
      ChatMessage(
        id: 'msg-5',
        role: ChatRole.agent,
        text: '好，我記住了。你住哪一區？有些補助或課程會有地區限制。',
        timestamp: now.subtract(const Duration(minutes: 2)),
      ),
      ChatMessage(
        id: 'msg-6',
        role: ChatRole.system,
        text: '媒伴更新了你的檔案',
        highlight: true,
        timestamp: now.subtract(const Duration(minutes: 1)),
      ),
    ];
  }

  List<ScriptedTurn> getScriptedTurns() {
    return const <ScriptedTurn>[
      ScriptedTurn(
        userLine: '我住台北大安區，現在還在想先找課程還是先做作品集。',
        agentLine: '了解，大安區可用資源不少。我會先找能快速累積作品的方案。',
        completenessGain: 0.04,
        understandingGain: <String, double>{'資源需求': 0.12},
        newBackgroundTags: <String>['台北大安區'],
      ),
      ScriptedTurn(
        userLine: '我也會擔心沒作品很難投實習。',
        agentLine: '這點很關鍵，我先推「探索向」職缺與可同步建立作品的實習。',
        completenessGain: 0.05,
        understandingGain: <String, double>{'限制條件': 0.18},
      ),
      ScriptedTurn(
        userLine: '如果有補助可以邊學邊找機會就太好了。',
        agentLine: '收到，我會優先配對轉職補助與實習媒合，並避開你不符資格的項目。',
        completenessGain: 0.06,
        understandingGain: <String, double>{'職涯方向': 0.1, '資源需求': 0.1},
      ),
    ];
  }

  List<ResourceMatch> getAutoMatchedResources() {
    return const <ResourceMatch>[
      ResourceMatch(
        id: 'res-1',
        title: '青年創意實習媒合平台',
        category: '實習媒合',
        description: '設計類職缺 3 個，符合文組背景與轉職意向。',
        matchScore: 0.87,
        deadline: '持續徵件',
        summary: '作品導向職缺，可邊做邊累積作品集。',
      ),
      ResourceMatch(
        id: 'res-2',
        title: '台北市跨域職能培訓補助',
        category: '轉職補助',
        description: '文組青年轉職補助，最高 6 萬元，截止 5/30。',
        matchScore: 0.92,
        deadline: '2026/05/30',
        summary: '含訓練課程補助，適合先補技能再求職。',
      ),
      ResourceMatch(
        id: 'res-3',
        title: '職涯探索心理測驗',
        category: '職涯探索',
        description: '針對方向未定青年設計，完成後提供個人化路徑。',
        matchScore: 0.74,
        deadline: '隨到隨測',
        summary: '先把方向收斂，再決定課程與投遞策略。',
      ),
    ];
  }

  List<CompassPrompt> getCompassPrompts() {
    return const <CompassPrompt>[
      CompassPrompt(
        id: 'cp-1',
        tag: '方向確認',
        title: '你目前是否有在考慮出國進修？',
        description: '部分資源（如國際獎學金、語言課程補助）需要確認你是否有此規劃。',
        accuracyBoost: 15,
      ),
      CompassPrompt(
        id: 'cp-2',
        tag: '資源偏好',
        title: '你比較傾向先上課，還是先找可累積作品的實習？',
        description: '這個偏好會影響媒伴的推播順序。',
        accuracyBoost: 10,
      ),
      CompassPrompt(
        id: 'cp-3',
        tag: '限制條件',
        title: '你是否可以接受跨區通勤？',
        description: '通勤範圍會影響媒合職缺與課程地點。',
        accuracyBoost: 8,
      ),
    ];
  }

  List<CoffeeChatStory> getCoffeeStories() {
    return const <CoffeeChatStory>[
      CoffeeChatStory(
        id: 'cc-1',
        title: '和「文組轉設計的 AJ」',
        subtitle: '昨天 · 相似度 91%',
        similarity: 91,
        badge: '很像你',
        bullets: <String>[
          '先找練習案再考慮課程，省時省錢',
          'Behance 比 IG 更容易被設計公司看見',
          '跨域補助和實習可同步進行',
        ],
      ),
      CoffeeChatStory(
        id: 'cc-2',
        title: '和「想轉品牌設計的 BJ」',
        subtitle: '3 天前 · 相似度 84%',
        similarity: 84,
        badge: '蠻像你',
        bullets: <String>['台北設計培訓課程報名很快，建議提早查', '文字能力是品牌設計加分項，不用擔心'],
      ),
      CoffeeChatStory(
        id: 'cc-3',
        title: '和「應屆找方向的 CJ」',
        subtitle: '5 天前 · 相似度 77%',
        similarity: 77,
        badge: '有點像你',
        bullets: <String>['先做職涯測驗再選方向，焦慮感明顯下降', '測驗結果比想像中具體，有路徑建議'],
      ),
    ];
  }

  List<InterventionCase> getInterventionCases() {
    return const <InterventionCase>[
      InterventionCase(
        id: 'case-1',
        userName: '林小雅',
        userBackground: '中文系 · 安區',
        interventionReason: '資格模糊',
        priority: '高',
        waitingDays: 1,
        relatedResources: <String>['跨域補助', '實習媒合'],
        profileCompleteness: 0.64,
        agentLogs: <String>[
          '14:20 廣播現況',
          '14:20 與資源機構 agent 媒合 + 地區條件衝突',
          '14:21 標記人工介入',
        ],
      ),
      InterventionCase(
        id: 'case-2',
        userName: '陳俊宏',
        userBackground: '機械系 · 新北市',
        interventionReason: '特殊情況',
        priority: '高',
        waitingDays: 2,
        relatedResources: <String>['青年就業補助'],
        profileCompleteness: 0.8,
        assignee: '王承辦',
        status: '承辦中',
        agentLogs: <String>['13:08 送件補件提醒', '13:12 承辦人已接手'],
      ),
      InterventionCase(
        id: 'case-3',
        userName: '張佳琳',
        userBackground: '設計系 · 中山區',
        interventionReason: '緊急',
        priority: '急',
        waitingDays: 0,
        relatedResources: <String>['創意實習平台'],
        profileCompleteness: 0.55,
        agentLogs: <String>['09:51 申請截止日今天', '09:52 連續提醒 2 次未回覆'],
      ),
      InterventionCase(
        id: 'case-4',
        userName: '王大明',
        userBackground: '法律系 · 中山區',
        interventionReason: '資格模糊',
        priority: '中',
        waitingDays: 3,
        relatedResources: <String>['青年就業補助'],
        profileCompleteness: 0.7,
        assignee: '李承辦',
        status: '承辦中',
        agentLogs: <String>['昨日 16:10 確認文件', '今日 08:45 等候補件'],
      ),
    ];
  }

  List<CommunityMessage> getCommunityMessages() {
    return const <CommunityMessage>[
      CommunityMessage(
        id: 'cm-1',
        sender: '小雅的 agent',
        badge: '使用者',
        time: '09:14',
        content: '大家好，我代表小雅剛加入這個社群。',
      ),
      CommunityMessage(
        id: 'cm-2',
        sender: '小雅的 agent',
        badge: '廣播',
        time: '09:15',
        content: '更新小雅的現況，尋求相關資源。',
        broadcastTitle: '現況廣播',
        broadcastBody: '剛從中文系畢業，想往視覺設計跨域，住台北大安區。對品牌與排版有興趣，尚未確定具體路徑。',
      ),
      CommunityMessage(
        id: 'cm-3',
        sender: '跨域培訓補助 agent',
        badge: '資源',
        time: '09:15',
        content: '符合小雅條件 92%，已推送通知。',
      ),
      CommunityMessage(
        id: 'cm-4',
        sender: '青年實習媒合 agent',
        badge: '資源',
        time: '09:15',
        content: '目前有 3 個設計類職缺符合，已推送。',
      ),
      CommunityMessage(
        id: 'cm-5',
        sender: '語言課程補助 agent',
        badge: '資源',
        time: '09:15',
        content: '需先確認是否有出國意向，暫不推送。',
      ),
      CommunityMessage(
        id: 'cm-6',
        sender: '阿哲的 agent',
        badge: '使用者',
        time: '09:22',
        content: '更新阿哲狀況：從零工轉職，想做 app。',
        broadcastTitle: '現況廣播',
        broadcastBody: '資金有限，優先找補助與第一個顧問或導師，台北市。',
      ),
    ];
  }

  DashboardSnapshot getDashboardSnapshot() {
    return DashboardSnapshot(
      kpis: const <KpiMetric>[
        KpiMetric(
          title: '活躍青年 agent',
          value: '1,284',
          delta: '12%',
          note: '較上月',
          isPositive: true,
        ),
        KpiMetric(
          title: '媒合成功率',
          value: '68%',
          delta: '5pp',
          note: '較上月',
          isPositive: true,
        ),
        KpiMetric(
          title: '資源推送總次',
          value: '4,731',
          delta: '94%',
          note: 'agent 自動處理',
          isPositive: true,
        ),
        KpiMetric(
          title: '人工介入率',
          value: '6.2%',
          delta: '1.8pp',
          note: '持續優化',
          isPositive: false,
        ),
      ],
      trend: const <TrendPoint>[
        TrendPoint(day: '4/1', value: 80),
        TrendPoint(day: '4/3', value: 88),
        TrendPoint(day: '4/5', value: 95),
        TrendPoint(day: '4/7', value: 103),
        TrendPoint(day: '4/9', value: 109),
        TrendPoint(day: '4/11', value: 114),
        TrendPoint(day: '4/13', value: 108),
        TrendPoint(day: '4/15', value: 120),
        TrendPoint(day: '4/17', value: 124),
        TrendPoint(day: '4/19', value: 118),
        TrendPoint(day: '4/21', value: 129),
        TrendPoint(day: '4/23', value: 133),
        TrendPoint(day: '4/25', value: 127),
        TrendPoint(day: '4/27', value: 141),
        TrendPoint(day: '4/28', value: 143),
      ],
      demand: const <DemandSlice>[
        DemandSlice(label: '轉職補助', value: 33, color: Color(0xFF7771E8)),
        DemandSlice(label: '實習媒合', value: 24, color: Color(0xFF24A97E)),
        DemandSlice(label: '創業資源', value: 19, color: Color(0xFFC78921)),
        DemandSlice(label: '職涯探索', value: 14, color: Color(0xFFD95486)),
        DemandSlice(label: '其他', value: 10, color: Color(0xFFB6B6B2)),
      ],
      resourceRanking: const <RankedStat>[
        RankedStat(label: '跨域培訓補助', value: 487),
        RankedStat(label: '青年實習媒合', value: 413),
        RankedStat(label: '創業貸款', value: 318),
        RankedStat(label: '職涯探索測驗', value: 276),
        RankedStat(label: '語言課程補助', value: 201),
        RankedStat(label: '育成中心計畫', value: 149),
      ],
      funnel: const <FunnelStage>[
        FunnelStage(label: '廣播發出', value: 1284, rateLabel: '100%'),
        FunnelStage(label: '推送資源', value: 1130, rateLabel: '88%'),
        FunnelStage(label: '使用者開啟', value: 950, rateLabel: '74%'),
        FunnelStage(label: '點擊了解', value: 706, rateLabel: '55%'),
        FunnelStage(label: '確認申請', value: 386, rateLabel: '30%'),
      ],
      districtDistribution: const <RankedStat>[
        RankedStat(label: '大安區', value: 218),
        RankedStat(label: '信義區', value: 184),
        RankedStat(label: '中山區', value: 164),
        RankedStat(label: '內湖區', value: 141),
        RankedStat(label: '松山區', value: 123),
        RankedStat(label: '文山區', value: 102),
        RankedStat(label: '其他', value: 352),
      ],
    );
  }
}
