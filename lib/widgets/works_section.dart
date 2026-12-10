import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class WorksSection extends StatelessWidget {
  const WorksSection({super.key});

  static final _works = [
    {
      'title': 'Chaat — Chat App',
      'tag': 'Flutter, Firebase',
      'color': const Color(0xFFFF6B47),
    },
    {
      'title': 'Student Portal',
      'tag': 'Flutter, REST API',
      'color': const Color(0xFF00BFA5),
    },
    {
      'title': 'Expense Tracker',
      'tag': 'Flutter, Sqflite',
      'color': const Color(0xFF7C4DFF),
    },
    {
      'title': 'E-Commerce UI Kit',
      'tag': 'Flutter, Provider',
      'color': const Color(0xFFFFC107),
    },
    {
      'title': 'Weather Dashboard',
      'tag': 'Flutter, OpenWeather',
      'color': const Color(0xFF26C6DA),
    },
    {
      'title': 'Habit Tracker',
      'tag': 'Flutter, Hive',
      'color': const Color(0xFFEF5350),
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
                'My Works',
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
            'Recent Projects\nI Have Built.',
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
            itemCount: _works.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossCount,
              mainAxisSpacing: 24,
              crossAxisSpacing: 24,
              childAspectRatio: Responsive.isMobile(context) ? 1.3 : 1.0,
            ),
            itemBuilder: (context, index) {
              final w = _works[index];
              return _WorkCard(
                title: w['title'] as String,
                tag: w['tag'] as String,
                color: w['color'] as Color,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WorkCard extends StatefulWidget {
  const _WorkCard({
    required this.title,
    required this.tag,
    required this.color,
  });
  final String title;
  final String tag;
  final Color color;

  @override
  State<_WorkCard> createState() => _WorkCardState();
}

class _WorkCardState extends State<_WorkCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(
            color: _hovered ? AppColors.accent : AppColors.border,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: widget.color.withValues(alpha: 0.85),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.phone_iphone,
                      size: 64,
                      color: Colors.white.withValues(alpha: 0.4),
                    ),
                    if (_hovered)
                      Container(
                        color: Colors.black.withValues(alpha: 0.4),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.link,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.tag,
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}