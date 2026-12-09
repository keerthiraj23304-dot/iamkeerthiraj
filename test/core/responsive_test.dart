import 'package:flutter_test/flutter_test.dart';
import 'package:keerthiraj_portfolio/core/utils/responsive.dart';

void main() {
  group('Responsive.columns', () {
    test('1 column on phones', () => expect(Responsive.columns(400), 1));
    test('2 columns on tablets', () => expect(Responsive.columns(700), 2));
    test('3 columns on desktop', () => expect(Responsive.columns(1000), 3));
    test('respects max', () => expect(Responsive.columns(1000, max: 2), 2));
  });

  test('itemWidth splits width minus gaps', () {
    expect(Responsive.itemWidth(940, 3, 20), 300);
    expect(Responsive.itemWidth(500, 1, 20), 500);
  });
}
