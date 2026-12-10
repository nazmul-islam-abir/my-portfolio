import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static final _services = [
    {
      'icon': Icons.phone_android,
      'title': 'Flutter App Development',
      'desc':
          'Cross-platform mobile apps for iOS and Android with a single codebase, optimized for performance.',
    },
    {
      'icon': Icons.web,
      'title': 'Responsive Web Apps',
      'desc':
          'Fast, SEO-friendly Flutter web applications that adapt beautifully to any screen size.',
    },
    {
      'icon': Icons.design_services,
      'title': 'UI / UX Design',
      'desc':
          'Clean, modern interfaces designed with attention to detail and a focus on user delight.',
    },
    {
      'icon': Icons.cloud,
      'title': 'Firebase & Backend',
      'desc':
          'Authentication, Firestore, Cloud Functions, and REST API integrations to power your apps.',
    },
    {
      'icon': Icons.bug_report,
      'title': 'Testing & QA',
      'desc':
          'Unit, widget, and integration tests to keep your app reliable as it grows.',
    },
    {
      'icon': Icons.rocket_launch,
      'title': 'App Store Deployment',
      'desc':
          'End-to-end support publishing your app to Google Play and the Apple App Store.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final padding = responsiveHorizontalPadding(context);
    final crossCount = Responsive.isMobile(context)
        ? 1
        : Responsive.isTablet(context)
            ? 2
            : 3;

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
                'My Services',
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 60,
                height: 1,
                color: AppColors.accent,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'What I Can Do\nFor You.',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: Responsive.isMobile(context) ? 28 : 40,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 60),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _services.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossCount,
              mainAxisSpacing: 24,
              crossAxisSpacing: 24,
              childAspectRatio: Responsive.isMobile(context) ? 1.1 : 0.95,
            ),
            itemBuilder: (context, index) {
              final svc = _services[index];
              return _ServiceCard(
                icon: svc['icon'] as IconData,
                title: svc['title'] as String,
                desc: svc['desc'] as String,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.desc,
  });
  final IconData icon;
  final String title;
  final String desc;

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(
            color: _hovered ? AppColors.accent : AppColors.border,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(widget.icon, color: AppColors.accent, size: 28),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Text(
                widget.desc,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
