import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/info_chip.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  static const _icons = [
    Icons.translate_rounded,
    Icons.language_rounded,
    Icons.place_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 820),
      padding: const EdgeInsets.all(28),
      decoration: AppTheme.card(radius: 28),
      child: Column(
        children: [
          for (final p in PortfolioData.about) ...[
            Text(
              p,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.mute,
                fontSize: 17,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 14),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              for (var i = 0; i < PortfolioData.languages.length; i++)
                InfoChip(
                  PortfolioData.languages[i],
                  icon: _icons[i % _icons.length],
                ),
            ],
          ),
        ],
      ),
    );
  }
}
