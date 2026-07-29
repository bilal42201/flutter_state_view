import 'package:flutter/material.dart';
import 'package:flutter_state_view/src/controller/state_controller.dart';
import 'package:flutter_state_view/src/controller/state_view_snapshot.dart';
import 'package:flutter_state_view/src/enums/state_transition.dart';
import 'package:flutter_state_view/src/enums/view_state.dart';
import 'package:flutter_state_view/src/theme/state_view_theme.dart';
import 'package:flutter_state_view/src/transitions/state_transition_wrapper.dart';
import 'package:flutter_state_view/src/utils/empty_detection.dart';
import 'package:flutter_state_view/src/widgets/empty/state_empty.dart';
import 'package:flutter_state_view/src/widgets/error/state_error.dart';
import 'package:flutter_state_view/src/widgets/loading/state_loading.dart';
import 'package:flutter_state_view/src/widgets/state_panel.dart';

/// Displays the correct UI for [ViewState] with optional data [T].
///
/// {@tool snippet}
/// ```dart
/// StateView<List<User>>(
///   state: ViewState.success,
///   data: users,
///   builder: (context, users) => UserList(users: users),
/// )
/// ```
/// {@end-tool}
class StateView<T> extends StatefulWidget {
  /// Creates a [StateView].
  const StateView({
    required this.state,
    super.key,
    this.data,
    this.builder,
    this.loading,
    this.empty,
    this.errorBuilder,
    this.idle,
    this.autoDetectEmpty = true,
    this.overlayLoading = false,
    this.animateTransitions = true,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
    this.onRetry,
    this.onRefresh,
    this.transition = StateTransition.fade,
    this.theme,
    this.error,
  });

  /// Current [ViewState].
  final ViewState state;

  /// Payload for [ViewState.success] and empty detection.
  final T? data;

  /// Builds success content when [state] is [ViewState.success].
  final Widget Function(BuildContext context, T data)? builder;

  /// Custom loading widget; defaults to [StateLoading.adaptive].
  final Widget? loading;

  /// Custom empty widget; defaults to [StateEmpty.noData].
  final Widget? empty;

  /// Custom error widget; defaults to [StateError.unknown].
  final Widget Function(BuildContext context, Object? error)? errorBuilder;

  /// Widget shown for [ViewState.idle]; defaults to [SizedBox.shrink].
  final Widget? idle;

  /// When true, [ViewState.success] with empty collections shows empty UI.
  final bool autoDetectEmpty;

  /// When true, loading appears over the last success content (e.g. refresh).
  final bool overlayLoading;

  /// Whether to animate between states.
  final bool animateTransitions;

  /// Duration for state transitions.
  final Duration animationDuration;

  /// Curve for state transitions.
  final Curve animationCurve;

  /// Retry callback used by default error widget.
  final VoidCallback? onRetry;

  /// When set, wraps success content in [RefreshIndicator].
  final Future<void> Function()? onRefresh;

  /// Animation when switching states.
  final StateTransition transition;

  /// Optional theme overrides for built-in widgets.
  final StateViewTheme? theme;

  /// Error object for [ViewState.error].
  final Object? error;

  /// Resolves [ViewState.success] to [ViewState.empty] when [autoDetectEmpty].
  ViewState effectiveStateFor(T? data, ViewState state) {
    if (state == ViewState.success && autoDetectEmpty && isDataEmpty(data)) {
      return ViewState.empty;
    }
    return state;
  }

  @override
  State<StateView<T>> createState() => _StateViewState<T>();
}

class _StateViewState<T> extends State<StateView<T>> {
  Widget? _lastSuccessChild;

  @override
  Widget build(BuildContext context) {
    final effectiveState =
        widget.effectiveStateFor(widget.data, widget.state);
    final resolvedTheme = context.stateViewTheme.merge(widget.theme);
    final duration = widget.animationDuration ==
            const Duration(milliseconds: 300)
        ? resolvedTheme.animationDuration
        : widget.animationDuration;
    final curve = widget.animationCurve == Curves.easeInOut
        ? resolvedTheme.animationCurve
        : widget.animationCurve;

    if (effectiveState == ViewState.success) {
      _lastSuccessChild = StatePanel(
        theme: widget.theme,
        child: _buildSuccess(context),
      );
    }

    if (widget.overlayLoading && widget.state == ViewState.loading) {
      final underlay = _lastSuccessChild ??
          (effectiveState != ViewState.loading
              ? _buildStateContent(context, effectiveState, resolvedTheme)
              : null);
      if (underlay != null) {
        return Stack(
          alignment: Alignment.center,
          children: [
            underlay,
            StatePanel(
              theme: widget.theme,
              child: ColoredBox(
                color: Colors.black.withValues(alpha: 0.08),
                child: SizedBox.expand(
                  child: widget.loading ?? StateLoading.adaptive(),
                ),
              ),
            ),
          ],
        );
      }
    }

    final content =
        _buildStateContent(context, effectiveState, resolvedTheme);

    return StateTransitionWrapper(
      transitionKey: effectiveState,
      transition: widget.transition,
      duration: duration,
      curve: curve,
      animate: widget.animateTransitions,
      child: content,
    );
  }

  Widget _buildStateContent(
    BuildContext context,
    ViewState resolved,
    StateViewTheme resolvedTheme,
  ) {
    switch (resolved) {
      case ViewState.idle:
        // Idle should not render a panel or background by default.
        return widget.idle ?? const SizedBox.shrink();
      case ViewState.loading:
        return StatePanel(
          theme: widget.theme,
          child: widget.loading ?? StateLoading.adaptive(),
        );
      case ViewState.empty:
        return StatePanel(
          theme: widget.theme,
          child: widget.empty ?? StateEmpty.noData(onAction: widget.onRetry),
        );
      case ViewState.error:
        return StatePanel(
          theme: widget.theme,
          child: widget.errorBuilder?.call(context, widget.error) ??
              StateError.unknown(
                onRetry: widget.onRetry,
                error: widget.error,
              ),
        );
      case ViewState.success:
        return StatePanel(
          theme: widget.theme,
          child: _buildSuccess(context),
        );
    }
  }

  Widget _buildSuccess(BuildContext context) {
    final success = _buildSuccessContent(context);
    if (widget.onRefresh != null) {
      return RefreshIndicator(
        onRefresh: widget.onRefresh!,
        child: success is ScrollView
            ? success
            : CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: success,
                  ),
                ],
              ),
      );
    }
    return success;
  }

  Widget _buildSuccessContent(BuildContext context) {
    final build = widget.builder;
    if (build == null) {
      return const SizedBox.shrink();
    }
    final payload = widget.data;
    if (payload == null) {
      return const SizedBox.shrink();
    }
    return build(context, payload);
  }
}

/// [StateView] driven by a [StateController].
///
/// {@tool snippet}
/// ```dart
/// ControlledStateView<List<Item>>(
///   controller: controller,
///   builder: (context, items) => ItemList(items: items),
/// )
/// ```
/// {@end-tool}
class ControlledStateView<T> extends StatelessWidget {
  /// Creates a controlled state view.
  const ControlledStateView({
    required this.controller,
    super.key,
    this.builder,
    this.loading,
    this.empty,
    this.errorBuilder,
    this.idle,
    this.autoDetectEmpty = true,
    this.overlayLoading = false,
    this.animateTransitions = true,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
    this.onRetry,
    this.onRefresh,
    this.transition = StateTransition.fade,
    this.theme,
  });

  /// Source of truth for state and data.
  final StateController<T> controller;

  /// Builds success UI from controller data.
  final Widget Function(BuildContext context, T data)? builder;

  /// Custom loading widget.
  final Widget? loading;

  /// Custom empty widget.
  final Widget? empty;

  /// Custom error widget.
  final Widget Function(BuildContext context, Object? error)? errorBuilder;

  /// Custom idle widget.
  final Widget? idle;

  /// Auto-detect empty collections on success.
  final bool autoDetectEmpty;

  /// Overlay loading on last success content.
  final bool overlayLoading;

  /// Animate state transitions.
  final bool animateTransitions;

  /// Transition duration.
  final Duration animationDuration;

  /// Transition curve.
  final Curve animationCurve;

  /// Retry callback.
  final VoidCallback? onRetry;

  /// Pull-to-refresh on success.
  final Future<void> Function()? onRefresh;

  /// Transition style.
  final StateTransition transition;

  /// Theme overrides.
  final StateViewTheme? theme;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<StateViewSnapshot<T>>(
      valueListenable: controller,
      builder: (context, snapshot, _) {
        return StateView<T>(
          state: snapshot.state,
          data: snapshot.data,
          error: snapshot.error,
          builder: builder,
          loading: loading,
          empty: empty,
          errorBuilder: errorBuilder,
          idle: idle,
          autoDetectEmpty: autoDetectEmpty,
          overlayLoading: overlayLoading,
          animateTransitions: animateTransitions,
          animationDuration: animationDuration,
          animationCurve: animationCurve,
          onRetry: onRetry,
          onRefresh: onRefresh,
          transition: transition,
          theme: theme,
        );
      },
    );
  }
}
