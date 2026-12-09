import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../shared/widgets/nav_bar.dart';
import '../../shared/widgets/reveal_on_scroll.dart';
import '../../shared/widgets/section_header.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';
import 'sections/hero_section.dart';
import 'sections/journey_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';

/// Section ids used by the nav bar. Order = order on the page.
abstract final class Sections {
  static const home = 'Home';
  static const about = 'About';
  static const journey = 'Journey';
  static const projects = 'Projects';
  static const skills = 'Skills';
  static const contact = 'Contact';

  static const all = [home, about, journey, projects, skills, contact];
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  final _keys = {for (final s in Sections.all) s: GlobalKey()};
  String _active = Sections.home;
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    final scrolled = _scroll.offset > 24;
    var active = Sections.home;
    for (final s in Sections.all) {
      final box = _keys[s]!.currentContext?.findRenderObject() as RenderBox?;
      if (box == null) continue;
      if (box.localToGlobal(Offset.zero).dy <= 160) active = s;
    }
    if (_scroll.position.extentAfter < 40) active = Sections.all.last;
    if (active != _active || scrolled != _scrolled) {
      setState(() {
        _active = active;
        _scrolled = scrolled;
      });
    }
  }

  void _goTo(String section) {
    final ctx = _keys[section]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  Widget _section(
    String id,
    String eyebrow,
    String lead,
    String highlight,
    Widget child,
  ) {
    return Padding(
      key: _keys[id],
      padding: const EdgeInsets.only(top: 88),
      child: RevealOnScroll(
        child: Column(
          children: [
            SectionHeader(eyebrow: eyebrow, lead: lead, highlight: highlight),
            const SizedBox(height: 36),
            child,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: NavBar(
        sections: Sections.all,
        active: _active,
        elevated: _scrolled,
        onSelect: _goTo,
      ),
      endDrawer: NavDrawer(
        sections: Sections.all,
        active: _active,
        onSelect: _goTo,
      ),
      floatingActionButton: AnimatedScale(
        scale: _scrolled ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        child: FloatingActionButton.small(
          tooltip: 'Back to top',
          backgroundColor: AppColors.blue,
          foregroundColor: Colors.white,
          onPressed: () => _goTo(Sections.home),
          child: const Icon(Icons.arrow_upward_rounded),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scroll,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Responsive.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  KeyedSubtree(
                    key: _keys[Sections.home],
                    child: HeroSection(
                      onSeeProjects: () => _goTo(Sections.projects),
                    ),
                  ),
                  _section(
                    Sections.about,
                    'Who I am',
                    'About ',
                    'me',
                    const AboutSection(),
                  ),
                  _section(
                    Sections.journey,
                    'Experience',
                    'My ',
                    'journey',
                    const JourneySection(),
                  ),
                  _section(
                    Sections.projects,
                    'Portfolio',
                    'Latest ',
                    'projects',
                    const ProjectsSection(),
                  ),
                  _section(
                    Sections.skills,
                    'What I do',
                    'Core ',
                    'skills',
                    const SkillsSection(),
                  ),
                  _section(
                    Sections.contact,
                    'Get in touch',
                    'Let’s ',
                    'talk',
                    const ContactSection(),
                  ),
                  const FooterSection(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
