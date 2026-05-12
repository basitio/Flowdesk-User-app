import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../core/app_provider.dart';
import '../../mock_data/mock_data.dart';
import '../../widgets/app_top_bar.dart';
import '../../widgets/shared_widgets.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final student = provider.student;
    final currentCycle = provider.currentCycle;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(),
      body: RefreshIndicator(
        onRefresh: () async => await Future.delayed(const Duration(milliseconds: 600)),
        color: AppColors.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text('Performance Reports',
                  style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
              const SizedBox(height: 4),
              Text('Track your cycle progress and earnings.',
                  style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textTertiary)),
              const SizedBox(height: 24),

              // Current Cycle Progress Card
              if (currentCycle != null)
                _CurrentCycleCard(cycle: currentCycle)
                    .animate()
                    .fade(duration: 500.ms)
                    .slideY(begin: 0.1, end: 0),
              
              const SizedBox(height: 20),

              // Stat cards row
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: '🔥',
                      label: 'Current Streak',
                      value: '${student.streakDays} Days',
                      delay: 100.ms,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: '✅',
                      label: 'Total Paid',
                      value: '${student.paidVideos} Videos',
                      delay: 200.ms,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Avg videos/week purple card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Avg Videos / Week',
                            style: GoogleFonts.poppins(fontSize: 13, color: Colors.white.withValues(alpha: 0.8))),
                        const SizedBox(height: 4),
                        Text('5.8',
                            style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w800, color: Colors.white)),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 32),
                    ),
                  ],
                ),
              ).animate().fade(delay: 300.ms).scale(begin: const Offset(0.95, 0.95)),
              const SizedBox(height: 24),

              // Upload Activity heatmap
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Upload Activity',
                            style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                        const Spacer(),
                        Text('Last 30 Days',
                            style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    HeatmapGrid(data: MockData.uploadActivity),
                  ],
                ),
              ).animate().fade(delay: 400.ms),
              const SizedBox(height: 24),

              // Earnings Trend bar chart
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Earnings Trend (Monthly)',
                        style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 180,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          gridData: const FlGridData(show: false),
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(
                            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const labels = ['Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov'];
                                  if (value.toInt() >= 0 && value.toInt() < labels.length) {
                                    return Padding(
                                      padding: const EdgeInsets.only(top: 8),
                                      child: Text(labels[value.toInt()],
                                          style: GoogleFonts.poppins(fontSize: 10, color: AppColors.textTertiary)),
                                    );
                                  }
                                  return const SizedBox();
                                },
                              ),
                            ),
                          ),
                          barGroups: MockData.earningsTrend.asMap().entries.map((e) {
                            final isMax = e.value == MockData.earningsTrend.reduce((a, b) => a > b ? a : b);
                            return BarChartGroupData(
                              x: e.key,
                              barRods: [
                                BarChartRodData(
                                  toY: e.value / 1000,
                                  color: isMax ? AppColors.primary : AppColors.primaryContainer,
                                  width: 24,
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                                  backDrawRodData: BackgroundBarChartRodData(
                                    show: true,
                                    toY: 50,
                                    color: AppColors.background,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                        swapAnimationDuration: const Duration(milliseconds: 800),
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: 500.ms),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _CurrentCycleCard extends StatelessWidget {
  final dynamic cycle;

  const _CurrentCycleCard({required this.cycle});

  @override
  Widget build(BuildContext context) {
    final currentVideos = cycle.videoCount;
    const targetVideos = 15; // Assume 15 is the target for now
    final progress = (currentVideos / targetVideos).clamp(0.0, 1.0);

    String formatDate(DateTime dt) {
      const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
      return '${months[dt.month-1]} ${dt.day}';
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('CURRENT CYCLE',
                    style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.primary)),
              ),
              const Spacer(),
              Text('${formatDate(cycle.startDate)} - ${formatDate(cycle.endDate)}',
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$currentVideos / $targetVideos',
                      style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                  Text('Videos Uploaded',
                      style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textTertiary)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('PKR ${currentVideos * 100}',
                      style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.accentTeal)),
                  Text('Earned So Far',
                      style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textTertiary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Stack(
            children: [
              Container(
                height: 10,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryLight]),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ).animate().shimmer(duration: 2.seconds, color: Colors.white.withValues(alpha: 0.3)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${(progress * 100).toInt()}% towards cycle completion',
            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Duration delay;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 8),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
          const SizedBox(height: 2),
          Text(value,
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
        ],
      ),
    ).animate().fade(delay: delay).slideX(begin: -0.1, end: 0);
  }
}

