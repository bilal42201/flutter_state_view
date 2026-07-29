import 'package:flutter/material.dart';
import 'package:flutter_state_view/src/enums/state_transition.dart';

/// Returns an [AnimatedSwitcher] transition builder for [transition].
AnimatedSwitcherTransitionBuilder stateTransitionBuilder(
  StateTransition transition,
) {
  switch (transition) {
    case StateTransition.none:
      return (child, animation) => child;
    case StateTransition.fade:
      return (child, animation) =>
          FadeTransition(opacity: animation, child: child);
    case StateTransition.scale:
      return (child, animation) =>
          ScaleTransition(scale: animation, child: child);
    case StateTransition.slide:
      return (child, animation) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.08),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(opacity: animation, child: child),
        );
      };
    case StateTransition.size:
      return (child, animation) => SizeTransition(
            sizeFactor: animation,
            alignment: Alignment.topCenter,
            child: FadeTransition(opacity: animation, child: child),
          );
    case StateTransition.switcher:
      return AnimatedSwitcher.defaultTransitionBuilder;
  }
}

/// Wraps [child] with state transition animation when [animate] is true.
class StateTransitionWrapper extends StatelessWidget {
  /// Creates a transition wrapper.
  const StateTransitionWrapper({
    required this.transitionKey,
    required this.transition,
    required this.duration,
    required this.curve,
    required this.animate,
    required this.child,
    super.key,
  });

  /// Changes when the visible state changes.
  final Object transitionKey;

  /// Transition style.
  final StateTransition transition;

  /// Animation duration.
  final Duration duration;

  /// Animation curve.
  final Curve curve;

  /// Whether to animate.
  final bool animate;

  /// Child to display.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!animate || transition == StateTransition.none) {
      return KeyedSubtree(key: ValueKey(transitionKey), child: child);
    }

    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: curve,
      switchOutCurve: curve,
      transitionBuilder: stateTransitionBuilder(transition),
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          alignment: Alignment.center,
          children: <Widget>[
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      child: KeyedSubtree(
        key: ValueKey(transitionKey),
        child: child,
      ),
    );
  }
}
