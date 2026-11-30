import 'dart:math' as math;

/// Calculates the Qibla bearing in degrees from true north.
class QiblaCalculator {
  static const double kaabaLatitude = 21.4225;
  static const double kaabaLongitude = 39.8262;

  static double bearing(double latitude, double longitude) {
    if (!latitude.isFinite ||
        !longitude.isFinite ||
        latitude.abs() >= 90 ||
        longitude.abs() > 180) {
      throw ArgumentError('Invalid coordinates');
    }

    final lat = latitude * math.pi / 180;
    final target = kaabaLatitude * math.pi / 180;
    final delta =
        (kaabaLongitude - longitude) * math.pi / 180;

    final y = math.sin(delta) * math.cos(target);
    final x = math.cos(lat) * math.sin(target) -
        math.sin(lat) * math.cos(target) * math.cos(delta);

    if (x.abs() < 1e-12 && y.abs() < 1e-12) {
      throw StateError('Qibla bearing is undefined');
    }

    return (math.atan2(y, x) * 180 / math.pi + 360) % 360;
  }
}
