/// Animation used when switching between [ViewState] presentations.
enum StateTransition {
  /// Instant switch with no animation.
  none,

  /// Cross-fade between states.
  fade,

  /// Scale in/out transition.
  scale,

  /// Slide from bottom.
  slide,

  /// Size animation between states.
  size,

  /// Uses [AnimatedSwitcher] default (fade + scale).
  switcher,
}
