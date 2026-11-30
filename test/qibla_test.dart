import 'package:test/test.dart';
import 'package:flutter_prayer_toolkit/flutter_prayer_toolkit.dart';

void main() {
  group('QiblaCalculator', () {
    test('Qibla direction from London', () {
      final result = QiblaCalculator.bearing(
        51.5074, -0.1278,
      );
      expect(result, closeTo(119, 1));
    });

    test('Qibla direction from Riyadh', () {
      final result = QiblaCalculator.bearing(
        24.7136, 46.6753,
      );
      expect(result, closeTo(243.8, 1));
    });

    test('Rejects invalid coordinates', () {
      expect(
        () => QiblaCalculator.bearing(100, 0),
        throwsArgumentError,
      );
    });

    test('Rejects non-finite coordinates', () {
      expect(
        () => QiblaCalculator.bearing(double.nan, 0),
        throwsArgumentError,
      );
    });
  });
}
