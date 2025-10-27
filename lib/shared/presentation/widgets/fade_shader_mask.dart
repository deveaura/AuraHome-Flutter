import 'package:flutter/material.dart';

class FadeShaderMask extends StatelessWidget {
  final Widget child;
  final TileMode tileMode;

  /// Axis along which to apply the fade. Vertical fades bottom edge by default.
  final Axis scrollDirection;

  /// Where the fade should start (0.0 = top, 1.0 = bottom).
  /// Defaults to 0.8 (fade starts at 80% of the extent).
  final double fadeStart;

  /// Length of the fade after [fadeStart] in the same axis (0.0–1.0).
  /// Defaults to 0.1 (fade spans 10% of the extent).
  final double fadeEnd;

  /// Optional alignment for the end of the gradient. If null, defaults to
  /// [Alignment.bottomCenter] for vertical fades and [AlignmentDirectional.centerEnd]
  /// for horizontal fades.
  final AlignmentGeometry? endAlignment;

  const FadeShaderMask({
    super.key,
    required this.child,
    this.tileMode = TileMode.clamp,
    this.scrollDirection = Axis.vertical,
    this.fadeStart = 0.8,
    this.fadeEnd = 0.1,
    this.endAlignment,
  });

  @override
  Widget build(BuildContext context) {
    // Clamp and derive stops:
    final double start = fadeStart.clamp(0.0, 1.0);
    final double end = (start + fadeEnd).clamp(0.0, 1.0);

    // Build a mask that keeps [0.0..start] fully visible, then fades to transparent
    // over [start..end], and stays transparent for [end..1.0].
    final List<double> stops = <double>[0.0, start, end, 1.0];
    final List<Color> colors = <Color>[
      Colors.black, // fully visible
      Colors.black, // fully visible until fade starts
      Colors.transparent, // fade to transparent
      Colors.transparent, // remain transparent
    ];

    final AlignmentGeometry begin = Alignment.center;

    final AlignmentGeometry finish =
        endAlignment ??
        ((scrollDirection == Axis.vertical)
            ? Alignment.bottomCenter
            : AlignmentDirectional.centerEnd);

    return Directionality(
      textDirection: Directionality.of(context),
      child: ClipRect(
        child: ShaderMask(
          // Use alpha mask so the child fades to transparent (reveals background image).
          blendMode: BlendMode.dstIn,
          shaderCallback: (bounds) {
            return _DirectionalLinearGradient(
              context,
              begin: begin,
              end: finish,
              tileMode: tileMode,
              colors: colors,
              stops: stops,
            ).createShader(bounds);
          },
          child: child,
        ),
      ),
    );
  }
}

class _DirectionalLinearGradient extends LinearGradient {
  final BuildContext context;
  const _DirectionalLinearGradient(
    this.context, {
    super.begin,
    super.end,
    super.tileMode,
    required super.colors,
    super.stops,
  });

  @override
  Shader createShader(Rect rect, {TextDirection? textDirection}) {
    return super.createShader(
      rect,
      textDirection: textDirection ?? Directionality.of(context),
    );
  }
}
