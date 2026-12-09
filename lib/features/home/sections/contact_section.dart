import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/launcher.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _ContactItem(
        icon: Icons.chat_rounded,
        color: AppColors.whatsapp,
        label: 'WhatsApp',
        value: 'Message me',
        onTap: () => Launcher.whatsApp(PortfolioData.whatsApp),
      ),
      _ContactItem(
        icon: Icons.mail_outline_rounded,
        color: AppColors.blue,
        label: 'Email',
        value: PortfolioData.email,
        onTap: () => Launcher.email(PortfolioData.email),
      ),
      _ContactItem(
        icon: Icons.phone_outlined,
        color: AppColors.sky,
        label: 'Phone',
        value: PortfolioData.phoneDisplay,
        onTap: () => Launcher.phone(PortfolioData.phone),
      ),
    ];

    return Column(
      children: [
        const Text(
          'Have a textbook, workbook or learning project in mind? I’d love to help.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.mute, fontSize: 17),
        ),
        const SizedBox(height: 26),
        LayoutBuilder(
          builder: (context, c) {
            const gap = 18.0;
            final cols = Responsive.columns(c.maxWidth);
            final w = Responsive.itemWidth(c.maxWidth, cols, gap);
            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [for (final i in items) SizedBox(width: w, child: i)],
            );
          },
        ),
      ],
    );
  }
}

class _ContactItem extends StatefulWidget {
  const _ContactItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  State<_ContactItem> createState() => _ContactItemState();
}

class _ContactItemState extends State<_ContactItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(22),
          decoration: AppTheme.card(hovered: _hover),
          child: Column(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: widget.color.withValues(alpha: 0.12),
                child: Icon(widget.icon, color: widget.color),
              ),
              const SizedBox(height: 12),
              Text(
                widget.label,
                style: const TextStyle(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.value,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.mute),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
