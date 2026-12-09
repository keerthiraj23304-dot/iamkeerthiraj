import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keerthiraj_portfolio/app.dart';
import 'package:keerthiraj_portfolio/data/portfolio_data.dart';
import 'package:keerthiraj_portfolio/features/projects/project_card.dart';
import 'package:keerthiraj_portfolio/features/projects/project_dialog.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  Size size = const Size(1280, 900),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const PortfolioApp(useGoogleFonts: false));
  // Let the splash finish and the page cross-fade in.
  await tester.pump(const Duration(milliseconds: 1500));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('splash leads to the home page', (tester) async {
    await _pumpApp(tester);
    expect(find.text(PortfolioData.role), findsOneWidget);
    expect(find.text(PortfolioData.tagline), findsOneWidget);
  });

  testWidgets('every project is rendered', (tester) async {
    await _pumpApp(tester);
    for (final p in PortfolioData.projects) {
      expect(find.text(p.title), findsOneWidget);
    }
    expect(
      find.byType(ProjectCard),
      findsNWidgets(PortfolioData.projects.length),
    );
  });

  testWidgets('tapping a project opens its dialog', (tester) async {
    await _pumpApp(tester);
    final first = PortfolioData.projects.first;
    final card = find.byType(ProjectCard).first;
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tap(card);
    await tester.pumpAndSettle();

    expect(find.byType(ProjectDialog), findsOneWidget);
    expect(find.text(first.description), findsNWidgets(2));

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(ProjectDialog), findsNothing);
  });

  testWidgets('mobile layout uses a menu drawer', (tester) async {
    await _pumpApp(tester, size: const Size(390, 844));
    expect(find.byTooltip('Menu'), findsOneWidget);
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsOneWidget);
  });
}
