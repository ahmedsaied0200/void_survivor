import 'dart:math' as math;

const double tau = math.pi * 2;

/// Wraps an angle into (-pi, pi].
double wrapAngle(double a) {
  while (a > math.pi) {
    a -= tau;
  }
  while (a <= -math.pi) {
    a += tau;
  }
  return a;
}

/// Rotates [from] toward [to] by at most [maxStep] radians.
double rotateTowards(double from, double to, double maxStep) {
  final diff = wrapAngle(to - from);
  if (diff.abs() <= maxStep) return to;
  return wrapAngle(from + maxStep * diff.sign);
}

double lerpDouble(double a, double b, double t) => a + (b - a) * t;

/// Frame-rate independent smoothing factor.
double smoothFactor(double sharpness, double dt) => 1 - math.exp(-sharpness * dt);

double dist2(double ax, double ay, double bx, double by) {
  final dx = ax - bx;
  final dy = ay - by;
  return dx * dx + dy * dy;
}

/// Squared distance from point (px,py) to segment (ax,ay)-(bx,by).
double pointSegmentDist2(double px, double py, double ax, double ay, double bx, double by) {
  final abx = bx - ax;
  final aby = by - ay;
  final len2 = abx * abx + aby * aby;
  var t = len2 == 0 ? 0.0 : ((px - ax) * abx + (py - ay) * aby) / len2;
  t = t.clamp(0.0, 1.0);
  final cx = ax + abx * t;
  final cy = ay + aby * t;
  return dist2(px, py, cx, cy);
}

/// Minimal easing helpers (keeps Flutter's animation library out of game code).
class Curves {
  const Curves._();

  static double easeIn(double t) => t * t;

  static double easeOut(double t) => 1 - (1 - t) * (1 - t);

  static double easeOutBack(double t) {
    const c1 = 1.70158, c3 = c1 + 1;
    final x = t - 1;
    return 1 + c3 * x * x * x + c1 * x * x;
  }
}
