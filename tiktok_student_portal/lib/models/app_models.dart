import '../core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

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

/// Safely parse a NicheType from a Firestore string value.
NicheType nicheFromString(String? value) {
  if (value == null) return NicheType.education;
  return NicheType.values.firstWhere(
    (e) => e.name == value,
    orElse: () => NicheType.education,
  );
}

/// Safely parse a VideoStatus from a Firestore string value.
VideoStatus videoStatusFromString(String? value) {
  if (value == null) return VideoStatus.pending;
  return VideoStatus.values.firstWhere(
    (e) => e.name == value,
    orElse: () => VideoStatus.pending,
  );
}

/// Safely parse a PaymentCycleStatus from a Firestore string value.
PaymentCycleStatus cycleStatusFromString(String? value) {
  if (value == null) return PaymentCycleStatus.pending;
  return PaymentCycleStatus.values.firstWhere(
    (e) => e.name == value,
    orElse: () => PaymentCycleStatus.pending,
  );
}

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

  /// Construct a [VideoModel] from a Firestore document snapshot.
  factory VideoModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return VideoModel(
      id: doc.id,
      niche: nicheFromString(data['niche'] as String?),
      link: (data['link'] as String?) ?? '',
      dateTime: (data['dateTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: videoStatusFromString(data['status'] as String?),
      amount: (data['amount'] as num?)?.toInt() ?? 100,
      title: data['title'] as String?,
    );
  }

  /// Construct a [VideoModel] from a Firestore map (e.g. embedded in a document).
  factory VideoModel.fromMap(String id, Map<String, dynamic> data) {
    return VideoModel(
      id: id,
      niche: nicheFromString(data['niche'] as String?),
      link: (data['link'] as String?) ?? '',
      dateTime: (data['dateTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: videoStatusFromString(data['status'] as String?),
      amount: (data['amount'] as num?)?.toInt() ?? 100,
      title: data['title'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'niche': niche.name,
      'link': link,
      'dateTime': Timestamp.fromDate(dateTime),
      'status': status.name,
      'amount': amount,
      if (title != null) 'title': title,
    };
  }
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

  /// Construct a [PaymentCycleModel] from a Firestore document snapshot.
  factory PaymentCycleModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PaymentCycleModel(
      id: doc.id,
      startDate: (data['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (data['endDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      videoCount: (data['videoCount'] as num?)?.toInt() ?? 0,
      totalAmount: (data['totalAmount'] as num?)?.toInt() ?? 0,
      status: cycleStatusFromString(data['status'] as String?),
      proofUrl: data['proofUrl'] as String?,
      videoIds: List<String>.from(data['videoIds'] as List? ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'videoCount': videoCount,
      'totalAmount': totalAmount,
      'status': status.name,
      if (proofUrl != null) 'proofUrl': proofUrl,
      'videoIds': videoIds,
    };
  }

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
  final String id;
  final String name;
  final String avatarInitials;
  final String email;
  final List<NicheVideoCount> nicheVideos;
  final int streakDays;
  final DateTime? lastUploadDate;
  final List<PaymentCycleModel> paymentCycles;

  const StudentModel({
    required this.id,
    required this.name,
    required this.avatarInitials,
    this.email = '',
    required this.nicheVideos,
    required this.streakDays,
    this.lastUploadDate,
    this.paymentCycles = const [],
  });

  /// Construct a [StudentModel] from a Firestore document snapshot.
  /// Payment cycles must be loaded separately (sub-collection).
  factory StudentModel.fromFirestore(DocumentSnapshot doc, {List<PaymentCycleModel> cycles = const []}) {
    final data = doc.data() as Map<String, dynamic>;
    final name = (data['name'] as String?) ?? 'Student';
    final lastUpload = (data['lastUploadDate'] as Timestamp?)?.toDate();

    // Calculate streak from lastUploadDate
    int streak = 0;
    if (lastUpload != null) {
      final diff = DateTime.now().difference(lastUpload).inDays;
      streak = diff <= 1 ? (data['streakDays'] as num?)?.toInt() ?? 0 : 0;
    }

    // Build nicheVideos from map in document
    final nicheMap = data['nicheCounts'] as Map<String, dynamic>? ?? {};
    final nicheVideos = nicheMap.entries.map((e) {
      return NicheVideoCount(
        niche: nicheFromString(e.key),
        count: (e.value as num?)?.toInt() ?? 0,
      );
    }).toList();

    return StudentModel(
      id: doc.id,
      name: name,
      avatarInitials: _initials(name),
      email: (data['email'] as String?) ?? '',
      nicheVideos: nicheVideos,
      streakDays: streak,
      lastUploadDate: lastUpload,
      paymentCycles: cycles,
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  StudentModel copyWith({
    String? id,
    String? name,
    String? avatarInitials,
    String? email,
    List<NicheVideoCount>? nicheVideos,
    int? streakDays,
    DateTime? lastUploadDate,
    List<PaymentCycleModel>? paymentCycles,
  }) {
    return StudentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      email: email ?? this.email,
      nicheVideos: nicheVideos ?? this.nicheVideos,
      streakDays: streakDays ?? this.streakDays,
      lastUploadDate: lastUploadDate ?? this.lastUploadDate,
      paymentCycles: paymentCycles ?? this.paymentCycles,
    );
  }

  int get totalVideos => paymentCycles.fold(0, (acc, c) => acc + c.videoCount);
  int get paidVideos => paymentCycles
      .where((c) => c.status == PaymentCycleStatus.paid)
      .fold(0, (acc, c) => acc + c.videoCount);
  int get pendingVideos => paymentCycles
      .where((c) => c.status != PaymentCycleStatus.paid)
      .fold(0, (acc, c) => acc + c.videoCount);

  int get totalEarnings => paymentCycles.fold(0, (acc, c) => acc + c.totalAmount);
  int get totalReceived => paymentCycles
      .where((c) => c.status == PaymentCycleStatus.paid)
      .fold(0, (acc, c) => acc + c.totalAmount);
  int get totalPending => paymentCycles
      .where((c) => c.status != PaymentCycleStatus.paid)
      .fold(0, (acc, c) => acc + c.totalAmount);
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
