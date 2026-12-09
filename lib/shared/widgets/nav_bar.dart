import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';
import '../../data/portfolio_data.dart';

/// Sticky top bar: logo on the left, links (or a menu button) on the right.
class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({
    super.key,
    required this.sections,
    required this.active,
    required this.onSelect,
    required this.elevated,
  });

  final List<String> sections;
  final String active;
  final ValueChanged<String> onSelect;
  final bool elevated;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final compact = Responsive.isCompactNav(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: AppColors.bg.withValues(alpha: elevated ? 0.96 : 1),
        boxShadow: elevated
            ? const [BoxShadow(color: AppColors.shadow, blurRadius: 18)]
            : const [],
      ),
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Responsive.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: preferredSize.height,
                child: Row(
                  children: [
                    _Logo(onTap: () => onSelect(sections.first)),
                    const Spacer(),
                    if (compact)
                      IconButton(
                        tooltip: 'Menu',
                        icon: const Icon(
                          Icons.menu_rounded,
                          color: AppColors.navy,
                        ),
                        onPressed: () => Scaffold.of(context).openEndDrawer(),
                      )
                    else
                      for (final s in sections)
                        _NavLink(
                          label: s,
                          active: s == active,
                          onTap: () => onSelect(s),
                        ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              PortfolioData.initials,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            PortfolioData.name,
            style: TextStyle(
              color: AppColors.navy,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: active ? Colors.white : AppColors.navy,
          backgroundColor: active ? AppColors.blue : Colors.transparent,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
        child: Text(label),
      ),
    );
  }
}

/// Drawer used on narrow screens.
class NavDrawer extends StatelessWidget {
  const NavDrawer({
    super.key,
    required this.sections,
    required this.active,
    required this.onSelect,
  });

  final List<String> sections;
  final String active;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bg,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 8),
            for (final s in sections)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: ListTile(
                  title: Text(
                    s,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: s == active ? Colors.white : AppColors.navy,
                    ),
                  ),
                  tileColor: s == active ? AppColors.blue : null,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    onSelect(s);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
