import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/app_colors.dart';
import '../models/app_models.dart';

class NicheBadgeChip extends StatelessWidget {
  final NicheType niche;
  final bool large;
  const NicheBadgeChip({super.key, required this.niche, this.large = false});

  @override
  Widget build(BuildContext context) {
    final info = nicheInfoMap[niche]!;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: large ? 14 : 10, vertical: large ? 6 : 4),
      decoration: BoxDecoration(
        color: info.bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        info.name.toUpperCase(),
        style: GoogleFonts.poppins(
          fontSize: large ? 12 : 10,
          fontWeight: FontWeight.w700,
          color: info.color,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final VideoStatus status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color textColor;
    String label;
    IconData icon;

    switch (status) {
      case VideoStatus.paid:
        bg = AppColors.paidBg;
        textColor = AppColors.paidText;
        label = 'Paid';
        icon = Icons.check_circle_outline;
        break;
      case VideoStatus.pending:
        bg = AppColors.pendingBg;
        textColor = AppColors.pendingText;
        label = 'Pending';
        icon = Icons.access_time;
        break;
      case VideoStatus.underReview:
        bg = const Color(0xFFEFF6FF);
        textColor = const Color(0xFF2563EB);
        label = 'Under Review';
        icon = Icons.search;
        break;
      case VideoStatus.approved:
        bg = AppColors.paidBg;
        textColor = AppColors.paidText;
        label = 'Approved';
        icon = Icons.check_circle;
        break;
      case VideoStatus.rejected:
        bg = const Color(0xFFFEE2E2);
        textColor = const Color(0xFFDC2626);
        label = 'Rejected';
        icon = Icons.cancel_outlined;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionTitle({super.key, required this.title, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF191C1D)),
        ),
        const Spacer(),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              actionLabel!,
              style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF4800B2)),
            ),
          ),
      ],
    );
  }
}

class SummaryStatCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final String prefix;
  final String subLabel;
  final Color iconBg;
  final Color iconColor;
  final Color? cardBg;
  final Color? valueColor;
  final int animDelay;

  const SummaryStatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.prefix = '',
    required this.subLabel,
    required this.iconBg,
    required this.iconColor,
    this.cardBg,
    this.valueColor,
    this.animDelay = 0,
  });

  @override
  State<SummaryStatCard> createState() => _SummaryStatCardState();
}

class _SummaryStatCardState extends State<SummaryStatCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    Future.delayed(Duration(milliseconds: widget.animDelay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(
        position: _slideAnim,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: widget.cardBg ?? Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: widget.cardBg != null ? Colors.transparent : AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(color: widget.iconBg, borderRadius: BorderRadius.circular(10)),
                    child: Icon(widget.icon, color: widget.iconColor, size: 20),
                  ),
                  Text(
                    widget.label,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: widget.cardBg != null ? Colors.white70 : AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CountUpText(
                value: int.tryParse(widget.value.replaceAll(',', '')) ?? 0,
                prefix: widget.prefix,
                style: GoogleFonts.poppins(
                  fontSize: widget.value.length > 8 ? 20 : 26,
                  fontWeight: FontWeight.w700,
                  color: widget.valueColor ?? (widget.cardBg != null ? Colors.white : AppColors.textPrimary),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                widget.subLabel,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: widget.cardBg != null ? Colors.white70 : AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeatmapGrid extends StatelessWidget {
  final List<int> data;
  const HeatmapGrid({super.key, required this.data});

  Color _colorForCount(int count) {
    if (count == 0) return const Color(0xFFE5E7EB);
    if (count == 1) return const Color(0xFFC4B5FD);
    if (count == 2) return const Color(0xFF7C3AED);
    return const Color(0xFF4800B2);
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 10,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 1,
      ),
      itemCount: data.length,
      itemBuilder: (context, index) {
        return TweenAnimationBuilder<double>(
          duration: Duration(milliseconds: 300 + index * 20),
          tween: Tween(begin: 0, end: 1),
          builder: (context, value, child) => Opacity(
            opacity: value,
            child: child,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: _colorForCount(data[index]),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        );
      },
    );
  }
}

class AchievementCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool unlocked;
  final Color iconColor;
  final Color iconBg;
  final Color borderColor;

  const AchievementCard({
    super.key,
    required this.icon,
    required this.label,
    required this.unlocked,
    required this.iconColor,
    required this.iconBg,
    required this.borderColor,
  });

  @override
  State<AchievementCard> createState() => _AchievementCardState();
}

class _AchievementCardState extends State<AchievementCard> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scaleAnim = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut),
    );
    if (widget.unlocked) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _ctrl.forward();
      });
    } else {
      _ctrl.value = 1.0;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: Opacity(
        opacity: widget.unlocked ? 1.0 : 0.5,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: widget.borderColor,
              width: widget.unlocked ? 1.5 : 1,
              style: widget.unlocked ? BorderStyle.solid : BorderStyle.solid,
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: widget.iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(widget.icon, color: widget.iconColor, size: 26),
              ),
              const SizedBox(height: 10),
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: widget.unlocked ? AppColors.textPrimary : AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NichePerformanceCard extends StatelessWidget {
  final NicheType niche;
  final int videoCount;
  final int earnings;
  final double progress;

  const NichePerformanceCard({
    super.key,
    required this.niche,
    required this.videoCount,
    required this.earnings,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    final info = nicheInfoMap[niche]!;
    final earningsStr = 'PKR ${_formatAmount(earnings)}';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: info.bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(info.icon, style: const TextStyle(fontSize: 22)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(info.name, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                Text('$videoCount Videos', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textTertiary)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(earningsStr, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700, color: const Color(0xFF2563EB))),
              const SizedBox(height: 4),
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 800),
                tween: Tween(begin: 0, end: progress),
                builder: (context, value, _) => Container(
                  width: 80,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: value,
                    child: Container(
                      decoration: BoxDecoration(
                        color: info.color,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatAmount(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
      count++;
    }
    return buffer.toString().split('').reversed.join('');
  }
}

class CountUpText extends StatelessWidget {
  final int value;
  final TextStyle style;
  final String prefix;
  final String suffix;
  final Duration duration;

  const CountUpText({
    super.key,
    required this.value,
    required this.style,
    this.prefix = '',
    this.suffix = '',
    this.duration = const Duration(milliseconds: 1000),
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: duration,
      tween: Tween(begin: 0, end: value.toDouble()),
      curve: Curves.easeOut,
      builder: (context, val, _) {
        final intVal = val.toInt();
        final formatted = _format(intVal);
        return Text('$prefix$formatted$suffix', style: style);
      },
    );
  }

  String _format(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write(',');
      buffer.write(str[i]);
      count++;
    }
    return buffer.toString().split('').reversed.join('');
  }
}
