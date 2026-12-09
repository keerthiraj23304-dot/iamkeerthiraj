import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/portfolio_data.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          const Divider(color: AppColors.border),
          const SizedBox(height: 20),
          Text(
            '© ${DateTime.now().year} ${PortfolioData.name} · Built with Flutter',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.mute),
          ),
        ],
      ),
    );
  }
}
