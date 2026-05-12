import '../core/app_colors.dart';
import 'package:flutter/material.dart';

enum NicheType { math, science, history, literature, tech, food, lifestyle, education, technology, finance, english }

class NicheInfo {
  final String name;
  final Color color;
  final Color bgColor;
  final String icon;

  const NicheInfo({required this.name, required this.color, required this.bgColor, required this.icon});
}

const Map<NicheType, NicheInfo> nicheInfoMap = {
  NicheType.math: NicheInfo(name: 'Math', color: AppColors.mathColor, bgColor: AppColors.mathBg, icon: 'Σ'),
  NicheType.science: NicheInfo(name: 'Science', color: AppColors.scienceColor, bgColor: AppColors.scienceBg, icon: '⚗'),
  NicheType.history: NicheInfo(name: 'History', color: AppColors.historyColor, bgColor: AppColors.historyBg, icon: '🏛'),
  NicheType.literature: NicheInfo(name: 'Literature', color: AppColors.literatureColor, bgColor: AppColors.literatureBg, icon: '📖'),
  NicheType.tech: NicheInfo(name: 'Tech', color: AppColors.techColor, bgColor: AppColors.techBg, icon: '💻'),
  NicheType.food: NicheInfo(name: 'Food', color: AppColors.foodColor, bgColor: AppColors.foodBg, icon: '🍽'),
  NicheType.lifestyle: NicheInfo(name: 'Lifestyle', color: AppColors.lifestyleColor, bgColor: AppColors.lifestyleBg, icon: '✨'),
  NicheType.education: NicheInfo(name: 'Education', color: AppColors.educationColor, bgColor: AppColors.educationBg, icon: '🎓'),
  NicheType.technology: NicheInfo(name: 'Technology', color: AppColors.technologyColor, bgColor: AppColors.technologyBg, icon: '🖥'),
  NicheType.finance: NicheInfo(name: 'Finance', color: AppColors.financeColor, bgColor: AppColors.financeBg, icon: '💰'),
  NicheType.english: NicheInfo(name: 'English', color: AppColors.literatureColor, bgColor: AppColors.literatureBg, icon: '📝'),
};

enum VideoStatus { paid, pending, underReview, approved, rejected }

enum PaymentCycleStatus { paid, pending, processing }

class VideoModel {
  final String id;
  final NicheType niche;
  final String link;
  final DateTime dateTime;
  final VideoStatus status;
  final int amount;
  final String? title;

  const VideoModel({
    required this.id,
    required this.niche,
    required this.link,
    required this.dateTime,
    required this.status,
    this.amount = 100,
    this.title,
  });
}

class PaymentCycleModel {
  final String id;
  final DateTime startDate;
  final DateTime endDate;
  final int videoCount;
  final int totalAmount;
  final PaymentCycleStatus status;
  final String? proofUrl;
  final List<String> videoIds;

  const PaymentCycleModel({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.videoCount,
    required this.totalAmount,
    required this.status,
    this.proofUrl,
    required this.videoIds,
  });

  PaymentCycleModel copyWith({
    String? id,
    DateTime? startDate,
    DateTime? endDate,
    int? videoCount,
    int? totalAmount,
    PaymentCycleStatus? status,
    String? proofUrl,
    List<String>? videoIds,
  }) {
    return PaymentCycleModel(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      videoCount: videoCount ?? this.videoCount,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      proofUrl: proofUrl ?? this.proofUrl,
      videoIds: videoIds ?? this.videoIds,
    );
  }
}

class NichePerformance {
  final NicheType niche;
  final int videoCount;
  final int earnings;
  final double progress;

  const NichePerformance({
    required this.niche,
    required this.videoCount,
    required this.earnings,
    required this.progress,
  });
}

class StudentModel {
  final String name;
  final String avatarInitials;
  final List<NicheVideoCount> nicheVideos;
  final int streakDays;
  final List<PaymentCycleModel> paymentCycles;

  const StudentModel({
    required this.name,
    required this.avatarInitials,
    required this.nicheVideos,
    required this.streakDays,
    this.paymentCycles = const [],
  });

  StudentModel copyWith({
    String? name,
    String? avatarInitials,
    List<NicheVideoCount>? nicheVideos,
    int? streakDays,
    List<PaymentCycleModel>? paymentCycles,
  }) {
    return StudentModel(
      name: name ?? this.name,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      nicheVideos: nicheVideos ?? this.nicheVideos,
      streakDays: streakDays ?? this.streakDays,
      paymentCycles: paymentCycles ?? this.paymentCycles,
    );
  }

  int get totalVideos => paymentCycles.fold(0, (sum, c) => sum + c.videoCount);
  int get paidVideos => paymentCycles
      .where((c) => c.status == PaymentCycleStatus.paid)
      .fold(0, (sum, c) => sum + c.videoCount);
  int get pendingVideos => paymentCycles
      .where((c) => c.status != PaymentCycleStatus.paid)
      .fold(0, (sum, c) => sum + c.videoCount);

  int get totalEarnings => paymentCycles.fold(0, (sum, c) => sum + c.totalAmount);
  int get totalReceived => paymentCycles
      .where((c) => c.status == PaymentCycleStatus.paid)
      .fold(0, (sum, c) => sum + c.totalAmount);
  int get totalPending => paymentCycles
      .where((c) => c.status != PaymentCycleStatus.paid)
      .fold(0, (sum, c) => sum + c.totalAmount);
}

class NicheVideoCount {
  final NicheType niche;
  final int count;
  const NicheVideoCount({required this.niche, required this.count});
}

class RecentSubmission {
  final String title;
  final String timeAgo;
  final NicheType niche;
  final VideoStatus status;
  final String thumbnailUrl;

  const RecentSubmission({
    required this.title,
    required this.timeAgo,
    required this.niche,
    required this.status,
    required this.thumbnailUrl,
  });
}
