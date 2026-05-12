import '../models/app_models.dart';

class MockData {
  static final List<PaymentCycleModel> paymentCycles = [
    PaymentCycleModel(
      id: 'cycle-1',
      startDate: DateTime(2023, 10, 1),
      endDate: DateTime(2023, 10, 15),
      videoCount: 15,
      totalAmount: 1500,
      status: PaymentCycleStatus.paid,
      proofUrl: 'https://picsum.photos/seed/proof1/400/600',
      videoIds: List.generate(15, (i) => "v${i + 1}"),
    ),
    PaymentCycleModel(
      id: 'cycle-2',
      startDate: DateTime(2023, 10, 16),
      endDate: DateTime(2023, 10, 31),
      videoCount: 12,
      totalAmount: 1200,
      status: PaymentCycleStatus.processing,
      videoIds: List.generate(12, (i) => "v${i + 16}"),
    ),
    PaymentCycleModel(
      id: 'cycle-3',
      startDate: DateTime(2023, 11, 1),
      endDate: DateTime(2023, 11, 15),
      videoCount: 8,
      totalAmount: 800,
      status: PaymentCycleStatus.pending,
      videoIds: List.generate(8, (i) => "v${i + 28}"),
    ),
  ];

  // Student
  static final StudentModel student = StudentModel(
    name: 'Student Name',
    avatarInitials: 'JC',
    nicheVideos: const [
      NicheVideoCount(niche: NicheType.math, count: 42),
      NicheVideoCount(niche: NicheType.science, count: 56),
      NicheVideoCount(niche: NicheType.english, count: 26),
    ],
    streakDays: 5,
    paymentCycles: paymentCycles,
  );

  // Payment stats
  static const int totalEarned = 145200;
  static const int totalReceived = 92000;
  static const int totalPending = 53200;
  static const String nextPaymentDate = 'Oct 15, 2023';

  static const List<NichePerformance> nichePerformances = [
    NichePerformance(niche: NicheType.technology, videoCount: 42, earnings: 68400, progress: 0.65),
    NichePerformance(niche: NicheType.education, videoCount: 18, earnings: 45200, progress: 0.40),
    NichePerformance(niche: NicheType.lifestyle, videoCount: 31, earnings: 31600, progress: 0.30),
  ];

  // Recent submissions
  static const List<RecentSubmission> recentSubmissions = [
    RecentSubmission(
      title: 'Calculus III: Chain Rule Part 2',
      timeAgo: '2 hours ago',
      niche: NicheType.math,
      status: VideoStatus.underReview,
      thumbnailUrl: 'https://picsum.photos/seed/calc1/48/48',
    ),
    RecentSubmission(
      title: 'Organic Chemistry Fundamentals',
      timeAgo: 'Yesterday',
      niche: NicheType.science,
      status: VideoStatus.approved,
      thumbnailUrl: 'https://picsum.photos/seed/chem1/48/48',
    ),
  ];

  // Video history - 30+ entries
  static List<VideoModel> get videoHistory => [
    // Oct 25, 2023
    VideoModel(id: 'v1', niche: NicheType.tech, link: 'tiktok.com/@creator/v/123456789', dateTime: DateTime(2023, 10, 25, 14, 20), status: VideoStatus.paid, title: 'Flutter Advanced Widgets'),
    VideoModel(id: 'v2', niche: NicheType.food, link: 'tiktok.com/@creator/v/987654321', dateTime: DateTime(2023, 10, 25, 9, 45), status: VideoStatus.pending, title: 'Biryani Recipe Tutorial'),
    // Oct 24, 2023
    VideoModel(id: 'v3', niche: NicheType.tech, link: 'tiktok.com/@creator/v/555444333', dateTime: DateTime(2023, 10, 24, 18, 12), status: VideoStatus.paid, title: 'React State Management'),
    // Oct 23, 2023
    VideoModel(id: 'v4', niche: NicheType.food, link: 'tiktok.com/@creator/v/777888999', dateTime: DateTime(2023, 10, 23, 11, 30), status: VideoStatus.paid, title: 'Quick Pasta Recipe'),
    // Oct 22, 2023
    VideoModel(id: 'v5', niche: NicheType.math, link: 'tiktok.com/@creator/v/444333222', dateTime: DateTime(2023, 10, 22, 8, 0), status: VideoStatus.pending, title: 'Calculus Basics Part 1'),
    // Oct 21, 2023
    VideoModel(id: 'v6', niche: NicheType.lifestyle, link: 'tiktok.com/@creator/v/111222333', dateTime: DateTime(2023, 10, 21, 16, 0), status: VideoStatus.paid, title: 'Morning Routine Tips'),
    VideoModel(id: 'v7', niche: NicheType.education, link: 'tiktok.com/@creator/v/222333444', dateTime: DateTime(2023, 10, 21, 10, 30), status: VideoStatus.paid, title: 'Study Hacks 101'),
    // Oct 20, 2023
    VideoModel(id: 'v8', niche: NicheType.tech, link: 'tiktok.com/@creator/v/333444555', dateTime: DateTime(2023, 10, 20, 14, 45), status: VideoStatus.pending, title: 'Python Data Science'),
    VideoModel(id: 'v9', niche: NicheType.math, link: 'tiktok.com/@creator/v/444555666', dateTime: DateTime(2023, 10, 20, 9, 0), status: VideoStatus.paid, title: 'Algebra Made Easy'),
    // Oct 19, 2023
    VideoModel(id: 'v10', niche: NicheType.science, link: 'tiktok.com/@creator/v/555666777', dateTime: DateTime(2023, 10, 19, 15, 20), status: VideoStatus.paid, title: 'Physics: Newton Laws'),
    // Oct 18, 2023
    VideoModel(id: 'v11', niche: NicheType.food, link: 'tiktok.com/@creator/v/666777888', dateTime: DateTime(2023, 10, 18, 12, 0), status: VideoStatus.paid, title: 'Healthy Breakfast Ideas'),
    VideoModel(id: 'v12', niche: NicheType.lifestyle, link: 'tiktok.com/@creator/v/777888111', dateTime: DateTime(2023, 10, 18, 8, 30), status: VideoStatus.pending, title: 'Productivity Habits'),
    // Oct 17, 2023
    VideoModel(id: 'v13', niche: NicheType.education, link: 'tiktok.com/@creator/v/888111222', dateTime: DateTime(2023, 10, 17, 16, 45), status: VideoStatus.paid, title: 'Speed Reading Technique'),
    VideoModel(id: 'v14', niche: NicheType.tech, link: 'tiktok.com/@creator/v/999222333', dateTime: DateTime(2023, 10, 17, 11, 0), status: VideoStatus.paid, title: 'AI Tools for Students'),
    // Oct 16, 2023
    VideoModel(id: 'v15', niche: NicheType.math, link: 'tiktok.com/@creator/v/111333444', dateTime: DateTime(2023, 10, 16, 14, 0), status: VideoStatus.pending, title: 'Trigonometry Tricks'),
    // Oct 15, 2023
    VideoModel(id: 'v16', niche: NicheType.science, link: 'tiktok.com/@creator/v/222444555', dateTime: DateTime(2023, 10, 15, 10, 20), status: VideoStatus.paid, title: 'Chemistry Reactions'),
    VideoModel(id: 'v17', niche: NicheType.food, link: 'tiktok.com/@creator/v/333555666', dateTime: DateTime(2023, 10, 15, 7, 45), status: VideoStatus.paid, title: 'Smoothie Bowl Recipe'),
    // Oct 14, 2023
    VideoModel(id: 'v18', niche: NicheType.lifestyle, link: 'tiktok.com/@creator/v/444666777', dateTime: DateTime(2023, 10, 14, 17, 30), status: VideoStatus.paid, title: 'Evening Wind Down Routine'),
    VideoModel(id: 'v19', niche: NicheType.tech, link: 'tiktok.com/@creator/v/555777888', dateTime: DateTime(2023, 10, 14, 13, 0), status: VideoStatus.paid, title: 'VS Code Extensions'),
    // Oct 13, 2023
    VideoModel(id: 'v20', niche: NicheType.education, link: 'tiktok.com/@creator/v/666888999', dateTime: DateTime(2023, 10, 13, 15, 45), status: VideoStatus.pending, title: 'Memory Techniques'),
    // Oct 12, 2023
    VideoModel(id: 'v21', niche: NicheType.math, link: 'tiktok.com/@creator/v/777999111', dateTime: DateTime(2023, 10, 12, 9, 30), status: VideoStatus.paid, title: 'Statistics Explained'),
    VideoModel(id: 'v22', niche: NicheType.science, link: 'tiktok.com/@creator/v/888111333', dateTime: DateTime(2023, 10, 12, 7, 0), status: VideoStatus.paid, title: 'Biology: Cell Division'),
    // Oct 11, 2023
    VideoModel(id: 'v23', niche: NicheType.food, link: 'tiktok.com/@creator/v/999333444', dateTime: DateTime(2023, 10, 11, 16, 0), status: VideoStatus.paid, title: 'Ramadan Special Desserts'),
    VideoModel(id: 'v24', niche: NicheType.tech, link: 'tiktok.com/@creator/v/111444555', dateTime: DateTime(2023, 10, 11, 12, 30), status: VideoStatus.pending, title: 'Git & GitHub Tutorial'),
    // Oct 10, 2023
    VideoModel(id: 'v25', niche: NicheType.lifestyle, link: 'tiktok.com/@creator/v/222555666', dateTime: DateTime(2023, 10, 10, 14, 15), status: VideoStatus.paid, title: 'Desk Setup Tour'),
    // Oct 9, 2023
    VideoModel(id: 'v26', niche: NicheType.education, link: 'tiktok.com/@creator/v/333666777', dateTime: DateTime(2023, 10, 9, 11, 0), status: VideoStatus.paid, title: 'Note Taking Methods'),
    VideoModel(id: 'v27', niche: NicheType.math, link: 'tiktok.com/@creator/v/444777888', dateTime: DateTime(2023, 10, 9, 8, 45), status: VideoStatus.paid, title: 'Linear Algebra Intro'),
    // Oct 8, 2023
    VideoModel(id: 'v28', niche: NicheType.science, link: 'tiktok.com/@creator/v/555888999', dateTime: DateTime(2023, 10, 8, 16, 30), status: VideoStatus.pending, title: 'Quantum Physics Basics'),
    VideoModel(id: 'v29', niche: NicheType.tech, link: 'tiktok.com/@creator/v/666999111', dateTime: DateTime(2023, 10, 8, 10, 0), status: VideoStatus.paid, title: 'CSS Grid Tutorial'),
    // Oct 7, 2023
    VideoModel(id: 'v30', niche: NicheType.food, link: 'tiktok.com/@creator/v/777111222', dateTime: DateTime(2023, 10, 7, 13, 45), status: VideoStatus.paid, title: 'Desi Street Food at Home'),
    VideoModel(id: 'v31', niche: NicheType.lifestyle, link: 'tiktok.com/@creator/v/888222333', dateTime: DateTime(2023, 10, 7, 9, 15), status: VideoStatus.paid, title: 'Journaling for Focus'),
    // Oct 6, 2023
    VideoModel(id: 'v32', niche: NicheType.education, link: 'tiktok.com/@creator/v/999444555', dateTime: DateTime(2023, 10, 6, 17, 0), status: VideoStatus.paid, title: 'Exam Prep Strategy'),
    VideoModel(id: 'v33', niche: NicheType.math, link: 'tiktok.com/@creator/v/111555666', dateTime: DateTime(2023, 10, 6, 11, 30), status: VideoStatus.pending, title: 'Integration Techniques'),
  ];

  // Upload activity (30 days, random)
  static final List<int> uploadActivity = [
    2, 0, 1, 3, 1, 0, 2,
    1, 3, 0, 2, 1, 3, 0,
    1, 2, 0, 1, 3, 2, 1,
    0, 2, 1, 3, 0, 1, 2,
    1, 0,
  ];

  // Earnings trend (6 months)
  static const List<double> earningsTrend = [18000, 24000, 21000, 35000, 28000, 31000];

  // Weekly niche chart
  static const List<Map<String, int>> weeklyNiche = [
    {'math': 3, 'science': 5},
    {'math': 6, 'science': 4},
    {'math': 4, 'science': 7},
    {'math': 5, 'science': 3},
  ];

  // Daily upload frequency
  static const List<double> dailyFrequency = [1, 3, 2, 4, 3, 5, 6];
  static const List<String> dayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
}
