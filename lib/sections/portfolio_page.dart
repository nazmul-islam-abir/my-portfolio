import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/about_section.dart';
import '../widgets/blog_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer.dart';
import '../widgets/hero_section.dart';
import '../widgets/journey_section.dart';
import '../widgets/nav_bar.dart';
import '../widgets/responsive.dart';
import '../widgets/services_section.dart';
import '../widgets/works_section.dart';

/// Section identifiers used by the nav bar to navigate.
class SectionId {
  static const home = 0;
  static const about = 1;
  static const services = 2;
  static const works = 3;
  static const journey = 4;
  static const blog = 5;
  static const contact = 6;

  static const labels = <String>[
    'Home',
    'About',
    'Services',
    'Works',
    'Journey',
    'Blog',
    'Contact',
  ];
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _sectionKeys = List.generate(7, (_) => GlobalKey());
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    int newIndex = _activeIndex;
    double closestDistance = double.infinity;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      final pos = box.localToGlobal(Offset.zero);
      final distance = (pos.dy - 100).abs();
      if (pos.dy <= 150 && distance < closestDistance) {
        closestDistance = distance;
        newIndex = i;
      }
    }
    if (newIndex != _activeIndex) {
      setState(() => _activeIndex = newIndex);
    }
  }

  void _scrollToSection(int index) {
    if (_scaffoldKey.currentState?.isEndDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }

    final keyContext = _sectionKeys[index].currentContext;
    if (keyContext == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final retry = _sectionKeys[index].currentContext;
        if (retry != null) {
          Scrollable.ensureVisible(
            retry,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOutCubic,
            alignment: 0.0,
          );
        }
      });
      return;
    }

    Scrollable.ensureVisible(
      keyContext,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
      alignment: 0.0,
    );
    setState(() => _activeIndex = index);
  }

  void _openDrawer() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.primaryBg,
      endDrawer: _Drawer(onTap: _scrollToSection),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: IgnorePointer(
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.5),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(180),
                  ),
                ),
              ),
            ),
          ),
          Column(
            children: [
              NavBar(
                activeIndex: _activeIndex,
                onNavigate: _scrollToSection,
                onMenuPressed: _openDrawer,
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxContentWidth),
                      child: Column(
                        children: [
                          _keyed(
                            _sectionKeys[SectionId.home],
                            const HeroSection(),
                          ),
                          const _Divider(),
                          _keyed(
                            _sectionKeys[SectionId.about],
                            const AboutSection(),
                          ),
                          const _Divider(),
                          _keyed(
                            _sectionKeys[SectionId.services],
                            const ServicesSection(),
                          ),
                          const _Divider(),
                          _keyed(
                            _sectionKeys[SectionId.works],
                            const WorksSection(),
                          ),
                          const _Divider(),
                          _keyed(
                            _sectionKeys[SectionId.journey],
                            const JourneySection(),
                          ),
                          const _Divider(),
                          _keyed(
                            _sectionKeys[SectionId.blog],
                            const BlogSection(),
                          ),
                          const _Divider(),
                          _keyed(
                            _sectionKeys[SectionId.contact],
                            const ContactSection(),
                          ),
                          const Footer(),
                        ],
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

  Widget _keyed(Key key, Widget child) =>
      KeyedSubtree(key: key, child: child);
}

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.border);
  }
}

class _Drawer extends StatelessWidget {
  const _Drawer({required this.onTap});
  final void Function(int index) onTap;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primaryBg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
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
              const SizedBox(height: 32),
              for (int i = 0; i < SectionId.labels.length; i++)
                InkWell(
                  onTap: () => onTap(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      SectionId.labels[i],
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}