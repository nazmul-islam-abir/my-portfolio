import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Decorative green dot + arrow above the right column (like reference)
        Positioned(
          top: 40,
          left: MediaQuery.of(context).size.width * 0.55,
          child: _DecorativeShape(),
        ),
        // Decorative orange curve on the left edge
        Positioned(
          top: 0,
          left: 0,
          child: Container(
            width: 60,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.4),
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(80),
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context) ? 24 : 80,
            vertical: Responsive.isMobile(context) ? 60 : 100,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 800;
              if (isMobile) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroName(),
                    const SizedBox(height: 40),
                    _HeroRightColumn(),
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(flex: 5, child: _HeroName()),
                  const SizedBox(width: 60),
                  Expanded(flex: 5, child: _HeroRightColumn()),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _HeroName extends StatelessWidget {
  const _HeroName();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Md Nazmul',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: responsiveHeroFontSize(context),
            fontWeight: FontWeight.w900,
            height: 1.0,
            letterSpacing: -2,
          ),
        ),
        Text(
          'Islam',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: responsiveHeroFontSize(context),
            fontWeight: FontWeight.w900,
            height: 1.0,
            letterSpacing: -2,
          ),
        ),
        const SizedBox(height: 60),
        // Social row
        Row(
          children: [
            _SocialDot(icon: Icons.facebook),
            const SizedBox(width: 16),
            _SocialDot(icon: Icons.alternate_email),
            const SizedBox(width: 16),
            _SocialDot(icon: Icons.brush),
          ],
        ),
      ],
    );
  }
}

class _SocialDot extends StatelessWidget {
  const _SocialDot({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.accent,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 14),
    );
  }
}

class _HeroRightColumn extends StatelessWidget {
  const _HeroRightColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Profile image with orange-bordered frame
        Center(
          child: Container(
            height: Responsive.isMobile(context) ? 320 : 420,
            width: Responsive.isMobile(context) ? 280 : 380,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: const DecorationImage(
                image: AssetImage(
                  'assets/FB_IMG_1774940215681.png',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        // Role label
        Row(
          children: [
            Text(
              'Flutter App Developer',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(height: 1, color: AppColors.border),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          "Based in Chittagong,\nI'm Flutter developer\nand CSE student.",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: Responsive.isMobile(context) ? 26 : 32,
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "CSE student at Premier University Chittagong, passionate about "
          "building beautiful cross-platform mobile apps with Flutter and "
          "creating delightful user experiences.",
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 24),
        _ContactLine(label: 'P', value: '+880 1XXX-XXXXXX'),
        const SizedBox(height: 8),
        _ContactLine(label: 'E', value: 'nazmul@example.com'),
      ],
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label : ',
          style: const TextStyle(
            color: AppColors.accent,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.accent,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _DecorativeShape extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Dark triangle/play-button shape
          CustomPaint(
            size: const Size(120, 120),
            painter: _TrianglePainter(),
          ),
          // Green dot
          Positioned(
            bottom: 30,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: AppColors.greenDot,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF2A2A2A)
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(size.width * 0.2, size.height * 0.15)
      ..lineTo(size.width * 0.85, size.height * 0.5)
      ..lineTo(size.width * 0.2, size.height * 0.85)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
