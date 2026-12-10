import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  static const _links = [
    'Home',
    'About',
    'Services',
    'Works',
    'Blog',
    'Contact',
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 40,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF141414),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Logo(),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: _links
                      .map(
                        (l) => Text(
                          l,
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 13,
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 24),
                _Socials(),
                const SizedBox(height: 24),
                const Text(
                  '© 2026 Md Nazmul Islam. All rights reserved.',
                  style: TextStyle(color: AppColors.textDim, fontSize: 12),
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _Logo(),
                Expanded(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 28,
                    children: _links
                        .map(
                          (l) => Text(
                            l,
                            style: const TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                _Socials(),
              ],
            ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.center,
          child: const Text(
            'H.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Md Nazmul Islam',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _Socials extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SocialIcon(icon: Icons.facebook),
        const SizedBox(width: 12),
        _SocialIcon(icon: Icons.alternate_email),
        const SizedBox(width: 12),
        _SocialIcon(icon: Icons.code),
        const SizedBox(width: 12),
        _SocialIcon(icon: Icons.business_center),
      ],
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(icon, color: AppColors.textPrimary, size: 14),
    );
  }
}