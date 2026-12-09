import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive.dart';

/// "eyebrow" label + two-tone title, e.g. "Latest **projects**".
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.lead,
    required this.highlight,
  });

  final String eyebrow;
  final String lead;
  final String highlight;

  @override
  Widget build(BuildContext context) {
    final size = Responsive.isMobile(context) ? 28.0 : 38.0;
    final style = Theme.of(context).textTheme.headlineLarge?.copyWith(
      color: AppColors.navy,
      fontSize: size,
      fontWeight: FontWeight.w800,
    );
    return Column(
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: const TextStyle(
            color: AppColors.sky,
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.4,
          ),
        ),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: lead),
              TextSpan(
                text: highlight,
                style: const TextStyle(color: AppColors.blue),
              ),
            ],
          ),
          textAlign: TextAlign.center,
          style: style,
        ),
        const SizedBox(height: 12),
        Container(
          width: 56,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppColors.brandGradient,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}
