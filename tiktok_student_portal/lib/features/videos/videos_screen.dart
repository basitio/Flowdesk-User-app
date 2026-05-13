import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import '../../core/app_provider.dart';
import '../../core/app_colors.dart';
import '../../models/app_models.dart';
import '../../widgets/app_top_bar.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  final List<_NicheTab> _nicheTabs = const [
    _NicheTab(label: 'All Niches', niche: null),
    _NicheTab(label: 'Tech', niche: NicheType.tech),
    _NicheTab(label: 'Food', niche: NicheType.food),
    _NicheTab(label: 'Lifestyle', niche: NicheType.lifestyle),
    _NicheTab(label: 'Math', niche: NicheType.math),
    _NicheTab(label: 'Science', niche: NicheType.science),
    _NicheTab(label: 'Education', niche: NicheType.education),
  ];

  String _fmtTime(DateTime dt) {
    final h = dt.hour == 0 || dt.hour == 12 ? 12 : dt.hour % 12;
    final min = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$h:$min $period';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final grouped = provider.videosByDate;
    final dateKeys = grouped.keys.toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: RefreshIndicator(
        onRefresh: () async => await Future.delayed(const Duration(milliseconds: 600)),
        color: AppColors.primary,
        child: Column(
          children: [
            // Niche filter tabs
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _nicheTabs.map((tab) {
                    final isActive = provider.selectedNicheFilter == tab.niche;
                    return GestureDetector(
                      onTap: () => provider.setNicheFilter(tab.niche),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                        decoration: BoxDecoration(
                          color: isActive ? AppColors.primary : Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isActive ? AppColors.primary : AppColors.border,
                          ),
                        ),
                        child: Text(
                          tab.label,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isActive ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: _DropdownFilter(
                label: provider.selectedCycleId == null
                    ? 'All Cycles'
                    : 'Cycle ${provider.selectedCycleId!.split('-').last}',
                icon: Icons.calendar_month_outlined,
                onTap: () => _showCyclePicker(context, provider),
              ),
            ),

            // Video list
            Expanded(
              child: provider.filteredVideos.isEmpty
                  ? _EmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
                      itemCount: dateKeys.length,
                      itemBuilder: (context, dateIndex) {
                        final dateKey = dateKeys[dateIndex];
                        final videos = grouped[dateKey]!;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Text(dateKey,
                                  style: GoogleFonts.poppins(
                                      fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textTertiary)),
                            ),
                            ...videos.asMap().entries.map((entry) {
                              return TweenAnimationBuilder<Offset>(
                                duration: Duration(milliseconds: 300 + entry.key * 60),
                                tween: Tween(begin: const Offset(-0.3, 0), end: Offset.zero),
                                builder: (context, offset, child) => FractionalTranslation(
                                  translation: offset,
                                  child: Opacity(
                                    opacity: (1 + offset.dx).clamp(0.0, 1.0),
                                    child: child,
                                  ),
                                ),
                                child: _VideoCard(video: entry.value, fmtTime: _fmtTime),
                              );
                            }),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCyclePicker(BuildContext context, AppProvider provider) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Filter by Cycle', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            ListTile(
              title: Text('All Cycles', style: GoogleFonts.poppins(fontSize: 14)),
              trailing: provider.selectedCycleId == null ? const Icon(Icons.check, color: AppColors.primary) : null,
              onTap: () {
                provider.setCycleIdFilter(null);
                Navigator.pop(context);
              },
            ),
            ...provider.student.paymentCycles.map((c) {
              final range = '${c.startDate.day}-${c.endDate.day} ${_getMonthName(c.startDate)}';
              return ListTile(
                title: Text('Cycle ${c.id.split('-').last} ($range)', 
                  style: GoogleFonts.poppins(fontSize: 14)),
                trailing: provider.selectedCycleId == c.id ? const Icon(Icons.check, color: AppColors.primary) : null,
                onTap: () {
                  provider.setCycleIdFilter(c.id);
                  Navigator.pop(context);
                },
              );
            }),
          ],
        ),
      ),
    );
  }



  String _getMonthName(DateTime dt) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[dt.month - 1];
  }
}

class _VideoCard extends StatelessWidget {
  final VideoModel video;
  final String Function(DateTime) fmtTime;
  const _VideoCard({required this.video, required this.fmtTime});

  @override
  Widget build(BuildContext context) {
    final info = nicheInfoMap[video.niche]!;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: info.bgColor, borderRadius: BorderRadius.circular(6)),
                child: Text(info.name.toUpperCase(),
                    style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: info.color, letterSpacing: 0.5)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () async {
              String url = video.link;
              if (!url.startsWith('http')) {
                url = 'https://$url';
              }
              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) await launchUrl(uri, mode: LaunchMode.externalApplication);
            },
            child: Text(
              video.link,
              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.primary, decoration: TextDecoration.underline),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.access_time, size: 13, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(fmtTime(video.dateTime),
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.videocam_off_outlined, size: 64, color: AppColors.border),
          const SizedBox(height: 16),
          Text('Koi video nahi mili.',
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textTertiary)),
          const SizedBox(height: 4),
          Text('Upload karo aur kamayi shuru karo! 🎬',
              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textTertiary)),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text('Upload Now', style: GoogleFonts.poppins(color: AppColors.primary, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _DropdownFilter extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData icon;
  const _DropdownFilter({required this.label, required this.onTap, this.icon = Icons.keyboard_arrow_down_rounded});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Expanded(child: Text(label, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary))),
            Icon(icon, size: 18, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

class _NicheTab {
  final String label;
  final NicheType? niche;
  const _NicheTab({required this.label, required this.niche});
}
