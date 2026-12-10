import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = responsiveHorizontalPadding(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: padding.horizontal,
        vertical: Responsive.isMobile(context) ? 60 : 100,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;
          final children = [
            const Expanded(flex: 5, child: _AboutLeft()),
            const SizedBox(width: 40, height: 40),
            const Expanded(flex: 5, child: _AboutRight()),
          ];
          if (isMobile) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children.map((c) {
                if (c is Expanded) return c.child;
                return c;
              }).toList(),
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          );
        },
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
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
    );
  }
}

class _AboutLeft extends StatelessWidget {
  const _AboutLeft();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionLabel('About Me'),
        const SizedBox(height: 24),
        Text(
          "You can't use up creativity.\nThe more you use, the more\nyou have in your significant mind.",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: Responsive.isMobile(context) ? 24 : 30,
            fontWeight: FontWeight.w700,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "Does any industry face a more complex audience journey and marketing "
          "sales process than B2B technology? Consider the number of people who "
          "influence a sale, the length of the decision-making cycle, the "
          "competing interests of the people who purchase, implement, manage, "
          "and use the technology. It's a lot meaningful content here.",
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
            height: 1.8,
          ),
        ),
        const SizedBox(height: 40),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '3',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 80,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(width: 16),
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Years Of',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Experience',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AboutRight extends StatelessWidget {
  const _AboutRight();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Any Type Of Query\n& Discussion.',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: Responsive.isMobile(context) ? 28 : 36,
            fontWeight: FontWeight.w700,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Let's talk with me",
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 40),
        InkWell(
          onTap: () {},
          child: Row(
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'info@hexbo.com',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.accent,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.accent),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: AppColors.accent,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
