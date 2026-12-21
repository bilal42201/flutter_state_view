import 'package:material_ui/material_ui.dart';

/// Visual defaults for [StateView] and built-in state widgets.
///
/// Resolve from [Theme.of] via [StateViewThemeExtension], or pass directly to
/// [StateView.theme].
@immutable
class StateViewTheme {
  /// Creates a theme configuration.
  const StateViewTheme({
    this.primaryColor,
    this.backgroundColor,
    this.titleStyle,
    this.subtitleStyle,
    this.buttonStyle,
    this.borderRadius = 12,
    this.spacing = 16,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
  });

  /// Accent color for icons and primary actions.
  final Color? primaryColor;

  /// Background for full-screen state panels.
  final Color? backgroundColor;

  /// Title text style for empty and error states.
  final TextStyle? titleStyle;

  /// Subtitle text style for empty and error states.
  final TextStyle? subtitleStyle;

  /// Style for action buttons in built-in states.
  final ButtonStyle? buttonStyle;

  /// Corner radius for cards and placeholders.
  final double borderRadius;

  /// Vertical spacing between illustration, title, and subtitle.
  final double spacing;

  /// Default animation duration for state transitions.
  final Duration animationDuration;

  /// Default animation curve for state transitions.
  final Curve animationCurve;

  /// Merges [other] over this theme; null fields keep existing values.
  StateViewTheme merge(StateViewTheme? other) {
    if (other == null) {
      return this;
    }
    return StateViewTheme(
      primaryColor: other.primaryColor ?? primaryColor,
      backgroundColor: other.backgroundColor ?? backgroundColor,
      titleStyle: other.titleStyle ?? titleStyle,
      subtitleStyle: other.subtitleStyle ?? subtitleStyle,
      buttonStyle: other.buttonStyle ?? buttonStyle,
      borderRadius: other.borderRadius,
      spacing: other.spacing,
      animationDuration: other.animationDuration,
      animationCurve: other.animationCurve,
    );
  }

  /// Linearly interpolates between two themes.
  static StateViewTheme lerp(StateViewTheme? a, StateViewTheme? b, double t) {
    if (a == null && b == null) {
      return const StateViewTheme();
    }
    if (a == null) {
      return b!;
    }
    if (b == null) {
      return a;
    }
    return StateViewTheme(
      primaryColor: Color.lerp(a.primaryColor, b.primaryColor, t),
      backgroundColor: Color.lerp(a.backgroundColor, b.backgroundColor, t),
      titleStyle: TextStyle.lerp(a.titleStyle, b.titleStyle, t),
      subtitleStyle: TextStyle.lerp(a.subtitleStyle, b.subtitleStyle, t),
      borderRadius: a.borderRadius + (b.borderRadius - a.borderRadius) * t,
      spacing: a.spacing + (b.spacing - a.spacing) * t,
      animationDuration: Duration(
        microseconds:
            (a.animationDuration.inMicroseconds +
                    (b.animationDuration.inMicroseconds -
                            a.animationDuration.inMicroseconds) *
                        t)
                .round(),
      ),
      animationCurve: t < 0.5 ? a.animationCurve : b.animationCurve,
    );
  }
}

/// [ThemeExtension] for app-wide [StateView] styling.
class StateViewThemeExtension extends ThemeExtension<StateViewThemeExtension> {
  /// Creates the extension.
  const StateViewThemeExtension({required this.data});

  /// Theme data.
  final StateViewTheme data;

  @override
  StateViewThemeExtension copyWith({StateViewTheme? data}) {
    return StateViewThemeExtension(data: data ?? this.data);
  }

  @override
  StateViewThemeExtension lerp(
    covariant ThemeExtension<StateViewThemeExtension>? other,
    double t,
  ) {
    if (other is! StateViewThemeExtension) {
      return this;
    }
    return StateViewThemeExtension(
      data: StateViewTheme.lerp(data, other.data, t),
    );
  }
}

/// Helpers to read [StateViewTheme] from [BuildContext].
extension StateViewThemeContext on BuildContext {
  /// Resolved [StateViewTheme] from [ThemeData] extension and [ThemeData].
  StateViewTheme get stateViewTheme {
    final extension = Theme.of(this).extension<StateViewThemeExtension>();
    final base = extension?.data ?? const StateViewTheme();
    final theme = Theme.of(this);
    return StateViewTheme(
      primaryColor: base.primaryColor ?? theme.colorScheme.primary,
      backgroundColor: base.backgroundColor ?? theme.colorScheme.surface,
      titleStyle:
          base.titleStyle ??
          theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      subtitleStyle:
          base.subtitleStyle ??
          theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
      buttonStyle: base.buttonStyle ?? FilledButton.styleFrom(),
      borderRadius: base.borderRadius,
      spacing: base.spacing,
      animationDuration: base.animationDuration,
      animationCurve: base.animationCurve,
    );
  }
}
