import 'package:flutter/material.dart';

import '../sections/portfolio_page.dart' show SectionId;
import '../theme/app_theme.dart';
import 'responsive.dart';

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.onMenuPressed,
    required this.onNavigate,
    required this.activeIndex,
  });

  final VoidCallback onMenuPressed;
  final void Function(int index) onNavigate;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    // Material wrapper so InkWell ripples work on Flutter Web.
    return Material(
      color: AppColors.primaryBg,
      child: SizedBox(
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo (also navigates Home)
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: InkWell(
                onTap: () {
                  debugPrint('Logo tapped');
                  onNavigate(SectionId.home);
                },
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'H.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),

            // Center links (hidden on mobile)
            if (!isMobile)
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < SectionId.labels.length; i++)
                      _NavLink(
                        label: SectionId.labels[i],
                        isActive: i == activeIndex,
                        onTap: () {
                          debugPrint('Nav tapped: ${SectionId.labels[i]}');
                          onNavigate(i);
                        },
                      ),
                  ],
                ),
              ),

            // Right icons
            Padding(
              padding: const EdgeInsets.only(right: 24),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => _showSearchDialog(context),
                    icon: const Icon(
                      Icons.search,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        debugPrint('Hamburger tapped');
                        onMenuPressed();
                      },
                      borderRadius: BorderRadius.circular(4),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Icon(
                          Icons.menu,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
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

  void _showSearchDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text(
            'Search',
            style: TextStyle(color: AppColors.textPrimary),
          ),
          content: TextField(
            autofocus: true,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: const InputDecoration(hintText: 'Type to search...'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(
                'Close',
                style: TextStyle(color: AppColors.accent),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      // Ensures the tap region is opaque even if the layout is tight.
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.accent : AppColors.textPrimary,
                fontSize: 15,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 2,
              width: 24,
              decoration: BoxDecoration(
                color: isActive ? AppColors.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
