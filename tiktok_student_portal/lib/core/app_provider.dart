import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../mock_data/mock_data.dart';

class AppProvider extends ChangeNotifier {
  // Auth
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  // Student
  StudentModel _student = MockData.student;
  StudentModel get student => _student;

  // Cycle Info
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

  // Videos
  List<VideoModel> _allVideos = MockData.videoHistory;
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
      final cycle = student.paymentCycles.firstWhere((c) => c.id == _selectedCycleId);
      result = result.where((v) => cycle.videoIds.contains(v.id)).toList();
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
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${months[dt.month-1]} ${dt.day}, ${dt.year}';
  }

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

  // Upload
  NicheType? _selectedUploadNiche;
  String _uploadLink = '';
  bool _isLoading = false;

  NicheType? get selectedUploadNiche => _selectedUploadNiche;
  String get uploadLink => _uploadLink;
  bool get isLoading => _isLoading;

  void selectUploadNiche(NicheType niche) {
    _selectedUploadNiche = niche;
    notifyListeners();
  }

  void setUploadLink(String link) {
    _uploadLink = link;
    notifyListeners();
  }

  Future<void> submitUpload() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    // Add new video to list
    if (_selectedUploadNiche != null && _uploadLink.isNotEmpty) {
      final newVideo = VideoModel(
        id: 'new_${DateTime.now().millisecondsSinceEpoch}',
        niche: _selectedUploadNiche!,
        link: _uploadLink,
        dateTime: DateTime.now(),
        status: VideoStatus.pending,
        title: 'New Video Upload',
      );
      _allVideos = [newVideo, ..._allVideos];

      // Update current cycle and student state
      final cycle = currentCycle;
      if (cycle != null) {
        final updatedCycle = cycle.copyWith(
          videoIds: [...cycle.videoIds, newVideo.id],
          videoCount: cycle.videoCount + 1,
          totalAmount: cycle.totalAmount + 100, // Assuming 100 per video
        );
        
        final updatedCycles = _student.paymentCycles.map((c) => c.id == updatedCycle.id ? updatedCycle : c).toList();
        _student = _student.copyWith(paymentCycles: updatedCycles);
      }
    }
    _isLoading = false;
    notifyListeners();
  }

  void resetUploadForm() {
    _selectedUploadNiche = null;
    _uploadLink = '';
    notifyListeners();
  }

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
