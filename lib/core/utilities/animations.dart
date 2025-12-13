import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Small helpers to reuse the same entrance animation across the app.
extension EntranceAnimations on Widget {
  /// Basic entrance animation: fade + move.
  Widget animateEntrance({
    Key? key,
    Duration fadeDuration = const Duration(milliseconds: 300),
    Duration moveDuration = const Duration(milliseconds: 200),
    Offset begin = const Offset(0, 15),
    Curve curve = Curves.easeIn,
    Duration delay = const Duration(milliseconds: 200),
  }) {
    return animate(key: key, delay: delay)
        .fade(duration: fadeDuration, curve: curve)
        .move(duration: moveDuration, begin: begin, curve: curve);
  }

  /// Entrance with a simple index-based stagger (useful for lists).
  Widget animateStaggeredEntrance({
    required int index,
    Duration stagger = const Duration(milliseconds: 80),
    Duration fadeDuration = const Duration(milliseconds: 400),
    Duration moveDuration = const Duration(milliseconds: 300),
    Offset begin = const Offset(0, 20),
    Curve curve = Curves.easeIn,
  }) {
    final delay = Duration(milliseconds: stagger.inMilliseconds * index);
    return animateEntrance(
      fadeDuration: fadeDuration,
      moveDuration: moveDuration,
      begin: begin,
      curve: curve,
      delay: delay,
    );
  }
}
