import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/launcher.dart';
import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/info_chip.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onSeeProjects});

  final VoidCallback onSeeProjects;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= Responsive.tablet - 100;
        final text = _HeroText(wide: wide, onSeeProjects: onSeeProjects);
        const art = _Monogram();
        return Padding(
          padding: EdgeInsets.symmetric(vertical: wide ? 72 : 40),
          child: wide
              ? Row(
                  children: [
                    Expanded(flex: 6, child: text),
                    const SizedBox(width: 40),
                    const Expanded(flex: 4, child: art),
                  ],
                )
              : Column(children: [art, const SizedBox(height: 32), text]),
        );
      },
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({required this.wide, required this.onSeeProjects});

  final bool wide;
  final VoidCallback onSeeProjects;

  @override
  Widget build(BuildContext context) {
    final align = wide ? CrossAxisAlignment.start : CrossAxisAlignment.center;
    final textAlign = wide ? TextAlign.start : TextAlign.center;
    final headline = Theme.of(context).textTheme.displayMedium;
    return Column(
      crossAxisAlignment: align,
      children: [
        const InfoChip(
          'Available for projects',
          icon: Icons.circle,
          filled: true,
        ),
        const SizedBox(height: 18),
        const Text(
          PortfolioData.nameKannada,
          style: TextStyle(
            color: AppColors.blue,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          PortfolioData.name,
          textAlign: textAlign,
          style: headline?.copyWith(
            color: AppColors.navy,
            fontSize: wide ? 60 : 42,
            fontWeight: FontWeight.w800,
            height: 1.05,
          ),
        ),
        const SizedBox(height: 14),
        ShaderMask(
          shaderCallback: AppColors.brandGradient.createShader,
          child: Text(
            PortfolioData.role,
            textAlign: textAlign,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            PortfolioData.tagline,
            textAlign: textAlign,
            style: const TextStyle(
              color: AppColors.mute,
              fontSize: 17,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: onSeeProjects,
              icon: const Icon(Icons.grid_view_rounded, size: 18),
              label: const Text('See my projects'),
            ),
            OutlinedButton.icon(
              onPressed: () => Launcher.whatsApp(PortfolioData.whatsApp),
              icon: const Icon(
                Icons.chat_rounded,
                size: 18,
                color: AppColors.whatsapp,
              ),
              label: const Text('WhatsApp me'),
            ),
          ],
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            for (final s in PortfolioData.stats)
              Container(
                width: 130,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: AppTheme.card(radius: 18),
                child: Column(
                  children: [
                    Text(
                      s.value,
                      style: const TextStyle(
                        color: AppColors.blue,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      s.label,
                      style: const TextStyle(
                        color: AppColors.mute,
                        fontSize: 13,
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

class _Monogram extends StatelessWidget {
  const _Monogram();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 300,
            height: 300,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [Color(0x550EA5E9), Color(0x001D5FD1)],
              ),
            ),
          ),
          Transform.rotate(
            angle: 0.18,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(52),
              ),
            ),
          ),
          Transform.rotate(
            angle: -0.08,
            child: Container(
              width: 190,
              height: 190,
              alignment: Alignment.center,
              decoration: AppTheme.card(radius: 52),
              child: const Text(
                PortfolioData.initials,
                style: TextStyle(
                  fontSize: 68,
                  fontWeight: FontWeight.w800,
                  color: AppColors.blue,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
