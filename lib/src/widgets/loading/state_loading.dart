import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_state_view/src/localization/state_view_strings.dart';
import 'package:smart_state_view/src/theme/state_view_theme.dart';

/// Built-in loading indicators for [StateView].
///
/// Each factory returns a standalone widget usable outside [StateView].
abstract final class StateLoading {
  /// Material [CircularProgressIndicator] centered in the viewport.
  static Widget material({Color? color, double? strokeWidth}) {
    return Builder(
      builder: (context) {
        return Center(
          child: Semantics(
            label: StateViewLocalizations.of(context).loadingSemanticsLabel,
            child: CircularProgressIndicator(
              color: color,
              strokeWidth: strokeWidth,
            ),
          ),
        );
      },
    );
  }

  /// Cupertino activity indicator.
  static Widget cupertino({Color? color}) {
    return Builder(
      builder: (context) {
        return Center(
          child: Semantics(
            label: StateViewLocalizations.of(context).loadingSemanticsLabel,
            child: CupertinoActivityIndicator(color: color),
          ),
        );
      },
    );
  }

  /// [CircularProgressIndicator] on Material, [CupertinoActivityIndicator] on
  /// iOS/macOS when using Cupertino design.
  static Widget adaptive({Color? color}) {
    return Builder(
      builder: (context) {
        final platform = Theme.of(context).platform;
        final useCupertino =
            platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;
        return Semantics(
          label: StateViewLocalizations.of(context).loadingSemanticsLabel,
          child: Center(
            child: useCupertino
                ? CupertinoActivityIndicator(color: color)
                : CircularProgressIndicator(color: color),
          ),
        );
      },
    );
  }

  /// Placeholder skeleton blocks.
  static Widget skeleton({
    int itemCount = 4,
    double height = 72,
    EdgeInsets padding = const EdgeInsets.all(16),
  }) {
    return Builder(
      builder: (context) {
        final theme = context.stateViewTheme;
        final colorScheme = Theme.of(context).colorScheme;
        final brightness = Theme.of(context).brightness;
        final baseColor = brightness == Brightness.dark
            ? colorScheme.surfaceContainerHighest.withValues(alpha: 0.55)
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.9);
        return Semantics(
          label: StateViewLocalizations.of(context).loadingSemanticsLabel,
          child: Padding(
            padding: padding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(itemCount, (index) {
                final isLast = index == itemCount - 1;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                        color: baseColor,
                        borderRadius: BorderRadius.circular(theme.borderRadius),
                      ),
                    ),
                    if (!isLast) SizedBox(height: theme.spacing),
                  ],
                );
              }),
            ),
          ),
        );
      },
    );
  }

  /// Shimmer effect over skeleton placeholders.
  static Widget shimmer({int itemCount = 4, double height = 72}) {
    return _ShimmerLoading(itemCount: itemCount, height: height);
  }

  /// Three bouncing dots.
  static Widget dots({Color? color, double size = 10}) {
    return _DotsLoading(color: color, size: size);
  }

  /// Pulsing circle indicator.
  static Widget pulse({Color? color, double size = 48}) {
    return _PulseLoading(color: color, size: size);
  }
}

class _ShimmerLoading extends StatefulWidget {
  const _ShimmerLoading({required this.itemCount, required this.height});

  final int itemCount;
  final double height;

  @override
  State<_ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<_ShimmerLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final shimmerDark = brightness == Brightness.dark;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: Alignment(-1 - _controller.value * 2, 0),
              end: Alignment(1 - _controller.value * 2, 0),
              colors: [
                shimmerDark
                    ? colorScheme.surfaceContainerHighest
                    : colorScheme.surfaceContainerHigh,
                shimmerDark
                    ? colorScheme.surfaceContainerLow
                    : colorScheme.surfaceContainerLowest,
                shimmerDark
                    ? colorScheme.surfaceContainerHighest
                    : colorScheme.surfaceContainerHigh,
              ],
              stops: const [0.1, 0.5, 0.9],
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: child,
        );
      },
      child: StateLoading.skeleton(
        itemCount: widget.itemCount,
        height: widget.height,
      ),
    );
  }
}

class _DotsLoading extends StatefulWidget {
  const _DotsLoading({this.color, this.size = 10});

  final Color? color;
  final double size;

  @override
  State<_DotsLoading> createState() => _DotsLoadingState();
}

class _DotsLoadingState extends State<_DotsLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;
    return Center(
      child: Semantics(
        label: StateViewLocalizations.of(context).loadingSemanticsLabel,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (index) {
                final delay = index * 0.2;
                final t = (_controller.value + delay) % 1.0;
                final offset = math.sin(t * math.pi) * 6;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Transform.translate(
                    offset: Offset(0, -offset),
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}

class _PulseLoading extends StatefulWidget {
  const _PulseLoading({this.color, this.size = 48});

  final Color? color;
  final double size;

  @override
  State<_PulseLoading> createState() => _PulseLoadingState();
}

class _PulseLoadingState extends State<_PulseLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? Theme.of(context).colorScheme.primary;
    return Center(
      child: Semantics(
        label: StateViewLocalizations.of(context).loadingSemanticsLabel,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final scale = 0.6 + (_controller.value * 0.4);
            final opacity = 0.35 + (1 - _controller.value) * 0.65;
            return Opacity(
              opacity: opacity,
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.25),
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 3),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
