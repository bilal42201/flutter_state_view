import 'package:flutter/material.dart';
import 'package:flutter_state_view/src/theme/state_view_theme.dart';

/// Full-area panel that applies [StateViewTheme.backgroundColor].
class StatePanel extends StatelessWidget {
  /// Wraps [child] with themed background and responsive padding.
  const StatePanel({
    required this.child,
    super.key,
    this.theme,
  });

  /// Panel content.
  final Widget child;

  /// Optional theme override.
  final StateViewTheme? theme;

  @override
  Widget build(BuildContext context) {
    final resolved = context.stateViewTheme.merge(theme);
    final background = resolved.backgroundColor ??
        Theme.of(context).colorScheme.surface;
    final highContrast = MediaQuery.highContrastOf(context);
    final textScaler = MediaQuery.textScalerOf(context);

    return ColoredBox(
      color: background,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: textScaler.clamp(
            minScaleFactor: 1,
            maxScaleFactor: highContrast ? 2.2 : 1.6,
          ),
        ),
        child: child,
      ),
    );
  }
}
