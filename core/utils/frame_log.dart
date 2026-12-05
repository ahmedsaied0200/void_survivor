import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// Optional frame-time logger for performance checks on real devices.
/// Off unless built with `--dart-define=FRAME_LOG=true`; then every 5
/// seconds it prints a summary to the device log (tag VSFRAME).
class FrameLog {
  FrameLog._();

  static const bool enabled = bool.fromEnvironment('FRAME_LOG');

  static void start() {
    if (!enabled) return;
    var frames = 0, slow = 0, worst = 0, totalUs = 0;
    var since = DateTime.now();
    SchedulerBinding.instance.addTimingsCallback((timings) {
      for (final t in timings) {
        final us = t.totalSpan.inMicroseconds;
        frames++;
        totalUs += us;
        if (us > 20000) slow++;
        if (us > worst) worst = us;
      }
      if (DateTime.now().difference(since).inSeconds >= 5 && frames > 0) {
        debugPrint('VSFRAME frames=$frames avg=${(totalUs / frames / 1000).toStringAsFixed(1)}ms '
            'slow(>20ms)=$slow worst=${(worst / 1000).toStringAsFixed(1)}ms');
        frames = slow = worst = totalUs = 0;
        since = DateTime.now();
      }
    });
  }
}
