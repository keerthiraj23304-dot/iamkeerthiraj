import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/portfolio_data.dart';

/// Short branded loader shown before the home page.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key, required this.onFinished});

  final VoidCallback onFinished;

  static const duration = Duration(milliseconds: 1400);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: duration,
          curve: Curves.easeInOut,
          onEnd: onFinished,
          builder: (_, v, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.rotate(
                angle: v * 0.6,
                child: Container(
                  width: 88,
                  height: 88,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: AppColors.brandGradient,
                    boxShadow: const [
                      BoxShadow(color: AppColors.glow, blurRadius: 28),
                    ],
                  ),
                  child: Transform.rotate(
                    angle: -v * 0.6,
                    child: const Text(
                      PortfolioData.initials,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: 160,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: v,
                    minHeight: 6,
                    backgroundColor: AppColors.border,
                    color: AppColors.blue,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${(v * 100).round()}%',
                style: const TextStyle(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
