import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'responsive.dart';

class BlogSection extends StatefulWidget {
  const BlogSection({super.key});

  static final _posts = <_BlogPost>[
    _BlogPost(
      title: 'Mastering Riverpod 2.0 in Flutter',
      excerpt:
          'A practical guide to refactoring your Flutter apps with the new '
          'Riverpod 2.0 syntax, code generation, and Notifier patterns.',
      date: 'Mar 12, 2026',
      readTime: '8 min',
      tag: 'Flutter',
      color: const Color(0xFFFF6B47),
      icon: Icons.phone_android,
    ),
    _BlogPost(
      title: 'Designing for Dark Mode',
      excerpt:
          'Lessons learned shipping a fully themed dark-mode app — color '
          'tokens, contrast, and Material 3 dynamic color.',
      date: 'Feb 28, 2026',
      readTime: '5 min',
      tag: 'UI / UX',
      color: const Color(0xFF7C4DFF),
      icon: Icons.dark_mode,
    ),
    _BlogPost(
      title: 'Firebase Auth: The Right Way',
      excerpt:
          'Authentication in Flutter with Firebase — secure patterns for '
          'email, Google, and anonymous sign-in that scale.',
      date: 'Feb 10, 2026',
      readTime: '7 min',
      tag: 'Backend',
      color: const Color(0xFFFFC107),
      icon: Icons.cloud,
    ),
    _BlogPost(
      title: 'From Idea to App Store',
      excerpt:
          'A complete walkthrough of taking a Flutter app from a blank '
          'project to a published iOS / Android listing.',
      date: 'Jan 22, 2026',
      readTime: '12 min',
      tag: 'Career',
      color: const Color(0xFF26C6DA),
      icon: Icons.rocket_launch,
    ),
    _BlogPost(
      title: 'Animations That Don\'t Annoy',
      excerpt:
          'Tasteful motion design for Flutter apps — when to animate, when '
          'to skip, and how to keep things snappy.',
      date: 'Jan 4, 2026',
      readTime: '6 min',
      tag: 'UI / UX',
      color: const Color(0xFFEF5350),
      icon: Icons.animation,
    ),
  ];

  @override
  State<BlogSection> createState() => _BlogSectionState();
}

class _BlogSectionState extends State<BlogSection> {
  late final PageController _pageController = PageController(
    viewportFraction: 0.78,
  );
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _pageController.removeListener(_onScroll);
    _pageController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final next = (_pageController.page ?? 0).round();
    if (next != _currentPage) setState(() => _currentPage = next);
  }

  void _go(int delta) {
    final next = (_currentPage + delta).clamp(0, BlogSection._posts.length - 1);
    _pageController.animateToPage(
      next,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = responsiveHorizontalPadding(context);
    final isMobile = Responsive.isMobile(context);
    final cardWidth = isMobile ? double.infinity : 360.0;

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
                'Latest Posts',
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  'From My Blog.',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: Responsive.isMobile(context) ? 28 : 40,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ),
              // Arrows
              _SliderArrow(
                icon: Icons.arrow_back,
                onTap: _currentPage == 0 ? null : () => _go(-1),
              ),
              const SizedBox(width: 12),
              _SliderArrow(
                icon: Icons.arrow_forward,
                onTap: _currentPage >= BlogSection._posts.length - 1
                    ? null
                    : () => _go(1),
              ),
            ],
          ),
          const SizedBox(height: 48),
          SizedBox(
            height: 420,
            child: PageView.builder(
              controller: _pageController,
              padEnds: false,
              physics: const BouncingScrollPhysics(),
              itemCount: BlogSection._posts.length,
              itemBuilder: (context, index) {
                final post = BlogSection._posts[index];
                return AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    double delta = 1.0;
                    if (_pageController.position.haveDimensions) {
                      final page = _pageController.page ?? index.toDouble();
                      delta = (page - index).abs().clamp(0.0, 1.0);
                    }
                    final scale = 1 - (delta * 0.06);
                    final opacity = 1 - (delta * 0.35);
                    return Transform.scale(
                      scale: scale,
                      child: Opacity(
                        opacity: opacity,
                        child: child,
                      ),
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: isMobile ? 0 : 24,
                    ),
                    child: SizedBox(
                      width: cardWidth,
                      child: _BlogCard(post: post),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 32),
          // Dot indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 0; i < BlogSection._posts.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _currentPage ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _currentPage
                        ? AppColors.accent
                        : AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SliderArrow extends StatelessWidget {
  const _SliderArrow({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: enabled ? AppColors.accent : AppColors.border,
              width: 1.5,
            ),
          ),
          child: Icon(
            icon,
            color: enabled ? AppColors.accent : AppColors.textDim,
            size: 20,
          ),
        ),
      ),
    );
  }
}

class _BlogPost {
  final String title;
  final String excerpt;
  final String date;
  final String readTime;
  final String tag;
  final Color color;
  final IconData icon;

  _BlogPost({
    required this.title,
    required this.excerpt,
    required this.date,
    required this.readTime,
    required this.tag,
    required this.color,
    required this.icon,
  });
}

class _BlogCard extends StatefulWidget {
  const _BlogCard({required this.post});
  final _BlogPost post;

  @override
  State<_BlogCard> createState() => _BlogCardState();
}

class _BlogCardState extends State<_BlogCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.post;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hovered ? AppColors.accent : AppColors.border,
          ),
          boxShadow: [
            if (_hovered)
              BoxShadow(
                color: p.color.withValues(alpha: 0.25),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Visual banner
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    p.color.withValues(alpha: 0.85),
                    p.color.withValues(alpha: 0.4),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -12,
                    top: -12,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            p.tag,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        Icon(p.icon, color: Colors.white, size: 36),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.calendar_today_outlined,
                              size: 12,
                              color: AppColors.textDim,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              p.date,
                              style: const TextStyle(
                                color: AppColors.textDim,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.access_time,
                              size: 12,
                              color: AppColors.textDim,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              p.readTime,
                              style: const TextStyle(
                                color: AppColors.textDim,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      p.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: Text(
                        p.excerpt,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        const Text(
                          'Read article',
                          style: TextStyle(
                            color: AppColors.accent,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          transform: Matrix4.translationValues(
                            _hovered ? 4 : 0,
                            0,
                            0,
                          ),
                          child: const Icon(
                            Icons.arrow_forward,
                            color: AppColors.accent,
                            size: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
