import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class JourneySection extends StatelessWidget {
  const JourneySection({super.key});

  static final _milestones = <_Milestone>[
    _Milestone(
      year: '2026 — Now',
      title: 'Premier University Chittagong',
      role: 'B.Sc. in Computer Science & Engineering',
      description:
          'Currently in my CSE program. Focusing on software engineering, '
          'mobile development, and modern web technologies.',
      side: _MilestoneSide.left,
      accent: AppColors.accent,
      tag: 'Education',
    ),
    _Milestone(
      year: '2025',
      title: 'Flutter & Cross-Platform Focus',
      role: 'Self-Directed Learning',
      description:
          'Dived deep into Flutter, Dart, and the Flutter ecosystem. Built '
          'several production-grade apps using Riverpod, Firebase, and REST APIs.',
      side: _MilestoneSide.right,
      accent: AppColors.greenDot,
      tag: 'Milestone',
    ),
    _Milestone(
      year: '2024',
      title: 'Open Source & Community',
      role: 'GitHub Contributor',
      description:
          'Started publishing side projects on GitHub and contributing to '
          'small open-source Flutter packages. Learned CI/CD and code review.',
      side: _MilestoneSide.left,
      accent: AppColors.accent,
      tag: 'Community',
    ),
    _Milestone(
      year: '2023',
      title: 'First Mobile App',
      role: 'Personal Project',
      description:
          'Shipped my first Flutter app end-to-end — from idea to Play Store '
          'listing. Discovered the joy of crafting delightful user experiences.',
      side: _MilestoneSide.right,
      accent: AppColors.greenDot,
      tag: 'Milestone',
    ),
    _Milestone(
      year: '2022',
      title: 'Higher Secondary Certificate',
      role: 'Science Group — Chittagong',
      description:
          'Completed HSC with a focus on science and mathematics. First '
          'exposure to programming through Python and C.',
      side: _MilestoneSide.left,
      accent: AppColors.accent,
      tag: 'Education',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final padding = responsiveHorizontalPadding(context);
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: padding.horizontal,
        vertical: Responsive.isMobile(context) ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'My Journey',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 16),
              Container(width: 60, height: 1, color: AppColors.accent),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'The Road So\nFar.',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: Responsive.isMobile(context) ? 28 : 40,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'A timeline of the moments, projects, and lessons that shaped me '
            'as a developer.',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 14,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              if (isMobile) {
                return _MobileTimeline(milestones: _milestones);
              }
              return _DesktopTimeline(milestones: _milestones);
            },
          ),
        ],
      ),
    );
  }
}

enum _MilestoneSide { left, right }

class _Milestone {
  final String year;
  final String title;
  final String role;
  final String description;
  final _MilestoneSide side;
  final Color accent;
  final String tag;

  _Milestone({
    required this.year,
    required this.title,
    required this.role,
    required this.description,
    required this.side,
    required this.accent,
    required this.tag,
  });
}

/// Centered spine with alternating left/right milestone cards.
class _DesktopTimeline extends StatelessWidget {
  const _DesktopTimeline({required this.milestones});
  final List<_Milestone> milestones;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Spine line
        Positioned.fill(
          child: Center(
            child: Container(
              width: 2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.accent.withValues(alpha: 0.1),
                    AppColors.accent.withValues(alpha: 0.5),
                    AppColors.greenDot.withValues(alpha: 0.5),
                    AppColors.accent.withValues(alpha: 0.1),
                  ],
                ),
              ),
            ),
          ),
        ),
        Column(
          children: [
            for (int i = 0; i < milestones.length; i++) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left card
                    Expanded(
                      child: milestones[i].side == _MilestoneSide.left
                          ? _MilestoneCard(milestone: milestones[i])
                          : const SizedBox.shrink(),
                    ),
                    // Spine dot, anchored at the top of the card row
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: _SpineDot(accent: milestones[i].accent),
                    ),
                    // Right card
                    Expanded(
                      child: milestones[i].side == _MilestoneSide.right
                          ? _MilestoneCard(milestone: milestones[i])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
              if (i < milestones.length - 1) const SizedBox(height: 20),
            ],
          ],
        ),
      ],
    );
  }
}

/// Mobile: single-column timeline with the spine on the left.
class _MobileTimeline extends StatelessWidget {
  const _MobileTimeline({required this.milestones});
  final List<_Milestone> milestones;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < milestones.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Spine column with dot at the top, line below
              SizedBox(
                width: 40,
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    _SpineDot(accent: milestones[i].accent),
                    if (i < milestones.length - 1)
                      Container(
                        width: 2,
                        height: 220, // visual line below the dot
                        color: AppColors.border,
                        margin: const EdgeInsets.only(top: 4),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 28),
                  child: _MilestoneCard(milestone: milestones[i]),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _SpineDot extends StatefulWidget {
  const _SpineDot({required this.accent});
  final Color accent;

  @override
  State<_SpineDot> createState() => _SpineDotState();
}

class _SpineDotState extends State<_SpineDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );

  @override
  void initState() {
    super.initState();
    // Subtle one-shot pulse from 0 → 1, then hold. No infinite loop,
    // so widget tests / pumpAndSettle won't time out.
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        return SizedBox(
          width: 36,
          height: 36,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer glow
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.accent.withValues(
                    alpha: 0.15 + (_ctrl.value * 0.15),
                  ),
                ),
              ),
              // Mid ring
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.accent.withValues(alpha: 0.35),
                ),
              ),
              // Core dot
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.accent,
                  boxShadow: [
                    BoxShadow(
                      color: widget.accent.withValues(alpha: 0.6),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MilestoneCard extends StatefulWidget {
  const _MilestoneCard({required this.milestone});
  final _Milestone milestone;

  @override
  State<_MilestoneCard> createState() => _MilestoneCardState();
}

class _MilestoneCardState extends State<_MilestoneCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final m = widget.milestone;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _hovered ? m.accent : AppColors.border,
            width: 1,
          ),
          boxShadow: [
            if (_hovered)
              BoxShadow(
                color: m.accent.withValues(alpha: 0.15),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: m.accent.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      m.tag.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: m.accent,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    m.year,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              m.title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              m.role,
              style: TextStyle(
                color: m.accent,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              m.description,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 13,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
