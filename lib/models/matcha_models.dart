import 'package:flutter/material.dart';

enum ChatRole { agent, user, system }

class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.role,
    required this.text,
    required this.timestamp,
    this.highlight = false,
  });

  final String id;
  final ChatRole role;
  final String text;
  final DateTime timestamp;
  final bool highlight;
}

class ScriptedTurn {
  const ScriptedTurn({
    required this.userLine,
    required this.agentLine,
    required this.completenessGain,
    required this.understandingGain,
    this.newInterestTags = const <String>[],
    this.newBackgroundTags = const <String>[],
  });

  final String userLine;
  final String agentLine;
  final double completenessGain;
  final Map<String, double> understandingGain;
  final List<String> newInterestTags;
  final List<String> newBackgroundTags;
}

class UserProfile {
  const UserProfile({
    required this.name,
    required this.backgroundTags,
    required this.interestTags,
    required this.understandingLevels,
    required this.profileCompleteness,
  });

  final String name;
  final List<String> backgroundTags;
  final List<String> interestTags;
  final Map<String, double> understandingLevels;
  final double profileCompleteness;

  UserProfile copyWith({
    String? name,
    List<String>? backgroundTags,
    List<String>? interestTags,
    Map<String, double>? understandingLevels,
    double? profileCompleteness,
  }) {
    return UserProfile(
      name: name ?? this.name,
      backgroundTags: backgroundTags ?? this.backgroundTags,
      interestTags: interestTags ?? this.interestTags,
      understandingLevels: understandingLevels ?? this.understandingLevels,
      profileCompleteness: profileCompleteness ?? this.profileCompleteness,
    );
  }
}

class ResourceMatch {
  const ResourceMatch({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.matchScore,
    required this.deadline,
    required this.summary,
  });

  final String id;
  final String title;
  final String category;
  final String description;
  final double matchScore;
  final String deadline;
  final String summary;
}

class CompassPrompt {
  const CompassPrompt({
    required this.id,
    required this.tag,
    required this.title,
    required this.description,
    required this.accuracyBoost,
  });

  final String id;
  final String tag;
  final String title;
  final String description;
  final int accuracyBoost;
}

class CoffeeChatStory {
  const CoffeeChatStory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.similarity,
    required this.bullets,
    required this.badge,
  });

  final String id;
  final String title;
  final String subtitle;
  final int similarity;
  final List<String> bullets;
  final String badge;
}

class InterventionCase {
  const InterventionCase({
    required this.id,
    required this.userName,
    required this.userBackground,
    required this.interventionReason,
    required this.priority,
    required this.waitingDays,
    required this.relatedResources,
    required this.profileCompleteness,
    required this.agentLogs,
    this.assignee,
    this.status = '待處理',
  });

  final String id;
  final String userName;
  final String userBackground;
  final String interventionReason;
  final String priority;
  final int waitingDays;
  final List<String> relatedResources;
  final double profileCompleteness;
  final List<String> agentLogs;
  final String? assignee;
  final String status;

  InterventionCase copyWith({String? assignee, String? status}) {
    return InterventionCase(
      id: id,
      userName: userName,
      userBackground: userBackground,
      interventionReason: interventionReason,
      priority: priority,
      waitingDays: waitingDays,
      relatedResources: relatedResources,
      profileCompleteness: profileCompleteness,
      agentLogs: agentLogs,
      assignee: assignee ?? this.assignee,
      status: status ?? this.status,
    );
  }
}

class CommunityMessage {
  const CommunityMessage({
    required this.id,
    required this.sender,
    required this.badge,
    required this.time,
    required this.content,
    this.broadcastTitle,
    this.broadcastBody,
  });

  final String id;
  final String sender;
  final String badge;
  final String time;
  final String content;
  final String? broadcastTitle;
  final String? broadcastBody;

  bool get hasBroadcast =>
      broadcastTitle != null &&
      broadcastBody != null &&
      broadcastBody!.isNotEmpty;
}

class KpiMetric {
  const KpiMetric({
    required this.title,
    required this.value,
    required this.delta,
    required this.note,
    required this.isPositive,
  });

  final String title;
  final String value;
  final String delta;
  final String note;
  final bool isPositive;
}

class TrendPoint {
  const TrendPoint({required this.day, required this.value});

  final String day;
  final double value;
}

class DemandSlice {
  const DemandSlice({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;
}

class RankedStat {
  const RankedStat({required this.label, required this.value});

  final String label;
  final int value;
}

class FunnelStage {
  const FunnelStage({
    required this.label,
    required this.value,
    required this.rateLabel,
  });

  final String label;
  final int value;
  final String rateLabel;
}

class DashboardSnapshot {
  const DashboardSnapshot({
    required this.kpis,
    required this.trend,
    required this.demand,
    required this.resourceRanking,
    required this.funnel,
    required this.districtDistribution,
  });

  final List<KpiMetric> kpis;
  final List<TrendPoint> trend;
  final List<DemandSlice> demand;
  final List<RankedStat> resourceRanking;
  final List<FunnelStage> funnel;
  final List<RankedStat> districtDistribution;
}
