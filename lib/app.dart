import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/portfolio_data.dart';
import 'features/home/home_page.dart';
import 'features/splash/splash_screen.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key, this.useGoogleFonts = true});

  /// Disabled in tests to avoid network font fetching.
  final bool useGoogleFonts;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${PortfolioData.name} · ${PortfolioData.role}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(useGoogleFonts: useGoogleFonts),
      home: const _Root(),
    );
  }
}

/// Shows the splash, then cross-fades into the home page.
class _Root extends StatefulWidget {
  const _Root();

  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  bool _ready = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: _ready
          ? const HomePage()
          : SplashScreen(
              key: const ValueKey('splash'),
              onFinished: () => setState(() => _ready = true),
            ),
    );
  }
}
