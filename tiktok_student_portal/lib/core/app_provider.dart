import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_models.dart';

class AppProvider extends ChangeNotifier {
  // ─── Firebase instances ───────────────────────────────────────────────────
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ─── Auth state ───────────────────────────────────────────────────────────
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  StreamSubscription<User?>? _authSubscription;

  // ─── Student & data ───────────────────────────────────────────────────────
  StudentModel _student = const StudentModel(
    id: '',
    name: 'Loading...',
    avatarInitials: '...',
    nicheVideos: [],
    streakDays: 0,
    paymentCycles: [],
  );
  StudentModel get student => _student;

  bool _isDataLoading = false;
  bool get isDataLoading => _isDataLoading;

  StreamSubscription<DocumentSnapshot>? _studentSubscription;
  StreamSubscription<QuerySnapshot>? _cyclesSubscription;
  StreamSubscription<QuerySnapshot>? _videosSubscription;

  // ─── Videos ───────────────────────────────────────────────────────────────
  List<VideoModel> _allVideos = [];
  NicheType? _selectedNicheFilter;
  String? _selectedCycleId;

  List<VideoModel> get allVideos => _allVideos;
  NicheType? get selectedNicheFilter => _selectedNicheFilter;
  String? get selectedCycleId => _selectedCycleId;

  List<VideoModel> get filteredVideos {
    List<VideoModel> result = _allVideos;
    if (_selectedNicheFilter != null) {
      result = result.where((v) => v.niche == _selectedNicheFilter).toList();
    }
    if (_selectedCycleId != null) {
      try {
        final cycle = student.paymentCycles.firstWhere((c) => c.id == _selectedCycleId);
        result = result.where((v) => cycle.videoIds.contains(v.id)).toList();
      } catch (_) {
        result = [];
      }
    }
    return result;
  }

  Map<String, List<VideoModel>> get videosByDate {
    final filtered = filteredVideos;
    final Map<String, List<VideoModel>> grouped = {};
    for (final video in filtered) {
      final key = _formatDate(video.dateTime);
      grouped.putIfAbsent(key, () => []).add(video);
    }
    return grouped;
  }

  String _formatDate(DateTime dt) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }

  // ─── Cycle ────────────────────────────────────────────────────────────────
  PaymentCycleModel? get currentCycle {
    if (student.paymentCycles.isEmpty) return null;
    try {
      return student.paymentCycles.lastWhere(
        (c) => c.status == PaymentCycleStatus.pending || c.status == PaymentCycleStatus.processing,
      );
    } catch (_) {
      return student.paymentCycles.last;
    }
  }

  // ─── Upload ───────────────────────────────────────────────────────────────
  NicheType? _selectedUploadNiche;
  String _uploadLink = '';
  bool _isLoading = false;

  NicheType? get selectedUploadNiche => _selectedUploadNiche;
  String get uploadLink => _uploadLink;
  bool get isLoading => _isLoading;

  // ─── Chart data (computed from real data) ─────────────────────────────────
  /// Number of uploads in the last 30 days (index 0 = oldest day).
  List<int> get uploadActivity {
    final now = DateTime.now();
    return List.generate(30, (i) {
      final day = now.subtract(Duration(days: 29 - i));
      return _allVideos.where((v) {
        return v.dateTime.year == day.year &&
            v.dateTime.month == day.month &&
            v.dateTime.day == day.day;
      }).length;
    });
  }

  /// Upload counts per day-of-week for the last 7 days (Mon–Sun).
  List<double> get dailyFrequency {
    final now = DateTime.now();
    return List.generate(7, (i) {
      final day = now.subtract(Duration(days: 6 - i));
      return _allVideos
          .where((v) =>
              v.dateTime.year == day.year &&
              v.dateTime.month == day.month &&
              v.dateTime.day == day.day)
          .length
          .toDouble();
    });
  }

  static const List<String> dayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  /// Monthly earnings totals for the last 6 months (oldest → newest).
  List<double> get earningsTrend {
    final now = DateTime.now();
    return List.generate(6, (i) {
      final monthOffset = 5 - i;
      final month = DateTime(now.year, now.month - monthOffset, 1);
      return _student.paymentCycles
          .where((c) =>
              c.startDate.year == month.year &&
              c.startDate.month == month.month)
          .fold(0.0, (acc, c) => acc + c.totalAmount);
    });
  }
  /// Month labels for the earnings trend (e.g., ["Jan", "Feb", ...]).
  List<String> get earningsTrendLabels {
    final now = DateTime.now();
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return List.generate(6, (i) {
      final monthOffset = 5 - i;
      final date = DateTime(now.year, now.month - monthOffset, 1);
      return months[date.month - 1];
    });
  }

  /// Calculated average videos uploaded per week over the last 30 days.
  double get avgVideosPerWeek {
    if (_allVideos.isEmpty) return 0.0;
    final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
    final recentVideos = _allVideos.where((v) => v.dateTime.isAfter(thirtyDaysAgo)).length;
    return (recentVideos / 4.28).toDouble(); // 30 days is ~4.28 weeks
  }

  // ─── Constructor / teardown ───────────────────────────────────────────────
  AppProvider() {
    _init();
  }

  void _init() {
    _authSubscription = _auth.authStateChanges().listen((user) {
      if (user != null) {
        _isLoggedIn = true;
        _subscribeToStudentData(user.uid);
      } else {
        _isLoggedIn = false;
        _cancelDataSubscriptions();
        _resetToDefaults();
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _cancelDataSubscriptions();
    super.dispose();
  }

  void _cancelDataSubscriptions() {
    _studentSubscription?.cancel();
    _cyclesSubscription?.cancel();
    _videosSubscription?.cancel();
    _studentSubscription = null;
    _cyclesSubscription = null;
    _videosSubscription = null;
  }

  void _resetToDefaults() {
    _student = const StudentModel(
      id: '',
      name: 'Loading...',
      avatarInitials: '...',
      nicheVideos: [],
      streakDays: 0,
      paymentCycles: [],
    );
    _allVideos = [];
    _isDataLoading = false;
  }

  // ─── Firestore listeners ──────────────────────────────────────────────────
  void _subscribeToStudentData(String uid) {
    _isDataLoading = true;
    notifyListeners();

    // 1. Student document
    _studentSubscription = _db
        .collection('students')
        .doc(uid)
        .snapshots()
        .listen((snap) {
      if (!snap.exists) {
        _isDataLoading = false;
        _student = _student.copyWith(name: 'User not registered');
        notifyListeners();
        return;
      }
      _student = StudentModel.fromFirestore(snap, cycles: _student.paymentCycles);
      _isDataLoading = false;
      notifyListeners();
    }, onError: (_) {
      _isDataLoading = false;
      notifyListeners();
    });

    // 2. Payment cycles sub-collection
    _cyclesSubscription = _db
        .collection('students')
        .doc(uid)
        .collection('paymentCycles')
        .orderBy('startDate', descending: false)
        .snapshots()
        .listen((snap) {
      final cycles = snap.docs.map((d) => PaymentCycleModel.fromFirestore(d)).toList();
      _student = _student.copyWith(paymentCycles: cycles);
      notifyListeners();
    });

    // 3. Videos sub-collection
    _videosSubscription = _db
        .collection('students')
        .doc(uid)
        .collection('videos')
        .orderBy('dateTime', descending: true)
        .snapshots()
        .listen((snap) {
      _allVideos = snap.docs.map((d) => VideoModel.fromFirestore(d)).toList();
      notifyListeners();
    });
  }

  // ─── Auth actions ─────────────────────────────────────────────────────────
  Future<String?> signInWithEmail(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
      return null; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return 'No account found for this email.';
        case 'wrong-password':
          return 'Incorrect password. Please try again.';
        case 'invalid-email':
          return 'Please enter a valid email address.';
        case 'user-disabled':
          return 'This account has been disabled.';
        case 'too-many-requests':
          return 'Too many attempts. Please wait and try again.';
        default:
          return 'Login failed: ${e.message}';
      }
    } catch (e) {
      return 'An unexpected error occurred.';
    }
  }

  Future<String?> signUpWithEmail(String email, String password, String name) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final uid = credential.user?.uid;
      if (uid != null) {
        // Create skeleton student document
        await _db.collection('students').doc(uid).set({
          'name': name.trim(),
          'email': email.trim(),
          'streakDays': 0,
          'nicheCounts': {},
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      return null; // success
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return 'This email is already registered.';
        case 'invalid-email':
          return 'Please enter a valid email address.';
        case 'weak-password':
          return 'The password is too weak.';
        default:
          return 'Registration failed: ${e.message}';
      }
    } catch (e) {
      return 'An unexpected error occurred.';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  // ─── Legacy shim (so existing go_router redirect works) ───────────────────
  void login() {
    // No-op: login is handled by FirebaseAuth, _init() will react automatically.
  }

  // ─── Filter actions ───────────────────────────────────────────────────────
  void setNicheFilter(NicheType? niche) {
    _selectedNicheFilter = niche;
    notifyListeners();
  }

  void setCycleIdFilter(String? cycleId) {
    _selectedCycleId = cycleId;
    notifyListeners();
  }

  void clearAllFilters() {
    _selectedNicheFilter = null;
    _selectedCycleId = null;
    notifyListeners();
  }

  // ─── Upload actions ───────────────────────────────────────────────────────
  void selectUploadNiche(NicheType niche) {
    _selectedUploadNiche = niche;
    notifyListeners();
  }

  void setUploadLink(String link) {
    _uploadLink = link;
    notifyListeners();
  }

  Future<void> submitUpload() async {
    if (_selectedUploadNiche == null || _uploadLink.isEmpty) return;
    _isLoading = true;
    notifyListeners();

    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      final now = DateTime.now();
      final newVideoRef = _db.collection('students').doc(uid).collection('videos').doc();

      final newVideo = VideoModel(
        id: newVideoRef.id,
        niche: _selectedUploadNiche!,
        link: _uploadLink,
        dateTime: now,
        status: VideoStatus.pending,
        amount: 100,
        title: 'New Video Upload',
      );

      // Determine or create current cycle
      final cycle = currentCycle;

      await _db.runTransaction((txn) async {
        // Write the video document
        txn.set(newVideoRef, newVideo.toFirestore());

        if (cycle != null) {
          // Update existing cycle
          final cycleRef = _db
              .collection('students')
              .doc(uid)
              .collection('paymentCycles')
              .doc(cycle.id);

          txn.update(cycleRef, {
            'videoCount': FieldValue.increment(1),
            'totalAmount': FieldValue.increment(100),
            'videoIds': FieldValue.arrayUnion([newVideoRef.id]),
          });
        } else {
          // Create a new cycle based on the current date
          final cycleId = _generateCycleId(now);
          final cycleDates = _cycleDatesFor(now);
          final cycleRef = _db
              .collection('students')
              .doc(uid)
              .collection('paymentCycles')
              .doc(cycleId);

          txn.set(cycleRef, {
            'startDate': Timestamp.fromDate(cycleDates.$1),
            'endDate': Timestamp.fromDate(cycleDates.$2),
            'videoCount': 1,
            'totalAmount': 100,
            'status': PaymentCycleStatus.pending.name,
            'videoIds': [newVideoRef.id],
          });
        }

        // Update student streak and lastUploadDate
        final studentRef = _db.collection('students').doc(uid);
        txn.update(studentRef, {
          'lastUploadDate': Timestamp.fromDate(now),
          'streakDays': FieldValue.increment(1),
        });
      });
    } catch (_) {
      // Errors are silent; the Firestore listener will keep state consistent.
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Returns cycle ID string like "2024-05-1" (first half) or "2024-05-2".
  String _generateCycleId(DateTime dt) {
    final half = dt.day <= 15 ? 1 : 2;
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-$half';
  }

  /// Returns (startDate, endDate) for the 15-day cycle containing [dt].
  (DateTime, DateTime) _cycleDatesFor(DateTime dt) {
    if (dt.day <= 15) {
      return (
        DateTime(dt.year, dt.month, 1),
        DateTime(dt.year, dt.month, 15, 23, 59, 59),
      );
    } else {
      final lastDay = DateTime(dt.year, dt.month + 1, 0).day;
      return (
        DateTime(dt.year, dt.month, 16),
        DateTime(dt.year, dt.month, lastDay, 23, 59, 59),
      );
    }
  }

  void resetUploadForm() {
    _selectedUploadNiche = null;
    _uploadLink = '';
    notifyListeners();
  }
}
