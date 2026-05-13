import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/app_provider.dart';
import '../../core/app_colors.dart';
import '../../models/app_models.dart';
import '../../widgets/app_top_bar.dart';
import '../../widgets/shared_widgets.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  String _fmt(int amount) {
    final s = amount.toString();
    final buf = StringBuffer();
    int c = 0;
    for (int i = s.length - 1; i >= 0; i--) {
      if (c > 0 && c % 3 == 0) buf.write(',');
      buf.write(s[i]);
      c++;
    }
    return buf.toString().split('').reversed.join('');
  }

  String _fmtDateRange(DateTime start, DateTime end) {
    const m = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${m[start.month - 1]} ${start.day} - ${m[end.month - 1]} ${end.day}, ${end.year}';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final student = provider.student;
    final currentCycle = provider.currentCycle;

    // Calculate totals using model getters
    final totalEarned = student.totalEarnings;
    final totalReceived = student.totalReceived;
    final totalPending = student.totalPending;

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

              // Hero earnings card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primary.withValues(alpha: 0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Lifetime Earnings',
                        style: GoogleFonts.poppins(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
                    const SizedBox(height: 8),
                    CountUpText(
                      value: totalEarned,
                      prefix: 'PKR ',
                      style: GoogleFonts.poppins(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white),
                      duration: const Duration(milliseconds: 1500),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_graph_rounded, color: Colors.white, size: 16),
                          const SizedBox(width: 6),
                          Text('Up to date',
                              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white)),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fade(duration: 500.ms).slideY(begin: 0.2, end: 0, curve: Curves.easeOutCirc),
              const SizedBox(height: 16),

              // Received / Pending row
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: 'Total Received',
                      value: 'PKR ${_fmt(totalReceived)}',
                      color: AppColors.accentTeal,
                      icon: Icons.account_balance_wallet_outlined,
                      delay: 100.ms,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: 'Currently Pending',
                      value: 'PKR ${_fmt(totalPending)}',
                      color: AppColors.accentAmber,
                      icon: Icons.pending_actions_rounded,
                      delay: 200.ms,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Next Cycle Info
              if (currentCycle != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.event_repeat_rounded, color: AppColors.primary),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Current Payment Cycle',
                                style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
                            Text(_fmtDateRange(currentCycle.startDate, currentCycle.endDate),
                                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.accentAmber.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(currentCycle.status == PaymentCycleStatus.processing ? 'Processing' : 'Active',
                            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.accentAmber)),
                      ),
                    ],
                  ),
                ).animate().fade(delay: 300.ms).slideX(begin: -0.1, end: 0),
              const SizedBox(height: 24),

              // Payment cycles section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Payment Cycles',
                      style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                  TextButton(
                    onPressed: () {},
                    child: Text('History',
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.primary)),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Payment cycles list
              ...student.paymentCycles.reversed.toList().asMap().entries.map((entry) {
                final index = entry.key;
                final cycle = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CycleCard(
                    cycle: cycle,
                    fmtDate: _fmtDateRange,
                    fmt: _fmt,
                    index: index,
                  ),
                );
              }),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final Duration delay;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
        ],
      ),
    ).animate().fade(delay: delay).scale(begin: const Offset(0.95, 0.95), curve: Curves.easeOutBack);
  }
}

class CycleCard extends StatelessWidget {
  final PaymentCycleModel cycle;
  final String Function(DateTime, DateTime) fmtDate;
  final String Function(int) fmt;
  final int index;

  const CycleCard({
    super.key,
    required this.cycle,
    required this.fmtDate,
    required this.fmt,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final statusLabel = _getStatusLabel();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: cycle.status == PaymentCycleStatus.paid ? () => _showProof(context) : null,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Date visualization
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(cycle.startDate.day.toString(),
                          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: statusColor)),
                      Text('START',
                          style: GoogleFonts.poppins(fontSize: 8, fontWeight: FontWeight.w700, color: statusColor)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // Cycle details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fmtDate(cycle.startDate, cycle.endDate),
                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.video_library_rounded, size: 12, color: AppColors.textTertiary),
                          const SizedBox(width: 4),
                          Text('${cycle.videoCount} Videos',
                              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
                        ],
                      ),
                    ],
                  ),
                ),
                // Status & Amount
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('PKR ${fmt(cycle.totalAmount)}',
                        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_getStatusIcon(), size: 12, color: statusColor),
                          const SizedBox(width: 4),
                          Text(statusLabel,
                              style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: statusColor)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (cycle.status == PaymentCycleStatus.paid) ...[
                  const SizedBox(width: 12),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textTertiary),
                ],
              ],
            ),
          ),
        ),
      ),
    ).animate().fade(delay: (400 + (index * 100)).ms).slideX(begin: 0.1, end: 0);
  }

  Color _getStatusColor() {
    switch (cycle.status) {
      case PaymentCycleStatus.paid:
        return AppColors.accentTeal;
      case PaymentCycleStatus.processing:
        return AppColors.primary;
      case PaymentCycleStatus.pending:
        return AppColors.accentAmber;
    }
  }

  String _getStatusLabel() {
    switch (cycle.status) {
      case PaymentCycleStatus.paid:
        return 'Paid';
      case PaymentCycleStatus.processing:
        return 'Processing';
      case PaymentCycleStatus.pending:
        return 'Waiting';
    }
  }

  IconData _getStatusIcon() {
    switch (cycle.status) {
      case PaymentCycleStatus.paid:
        return Icons.verified_rounded;
      case PaymentCycleStatus.processing:
        return Icons.sync_rounded;
      case PaymentCycleStatus.pending:
        return Icons.timer_outlined;
    }
  }

  void _showProof(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Proof',
      barrierColor: Colors.black.withValues(alpha: 0.8),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, anim1, anim2) {
        return Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 3 / 4,
                    child: Image.network(
                      cycle.proofUrl ?? 'https://picsum.photos/seed/proof/400/600',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.primaryContainer,
                        child: const Icon(Icons.image_not_supported, color: AppColors.primary, size: 48),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    children: [
                      Text('Proof of Payment',
                          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                      Text('Transaction ID: #${cycle.id.split('-').last.toUpperCase()}',
                          style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text('Close', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ).animate().scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack);
      },
    );
  }
}
