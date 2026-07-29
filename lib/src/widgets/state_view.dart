import 'package:flutter/material.dart';
import 'package:state_view/src/controller/state_controller.dart';
import 'package:state_view/src/enums/state_transition.dart';
import 'package:state_view/src/enums/view_state.dart';
import 'package:state_view/src/theme/state_view_theme.dart';
import 'package:state_view/src/transitions/state_transition_wrapper.dart';
import 'package:state_view/src/utils/empty_detection.dart';
import 'package:state_view/src/widgets/empty/state_empty.dart';
import 'package:state_view/src/widgets/error/state_error.dart';
import 'package:state_view/src/widgets/loading/state_loading.dart';

/// Displays the correct UI for [ViewState] with optional data [T].
///
/// ```dart
/// StateView<List<User>>(
///   state: ViewState.success,
///   data: users,
///   builder: (context, users) => UserList(users: users),
/// )
/// ```
class StateView<T> extends StatelessWidget {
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

  /// When true, loading appears over success content (e.g. refresh).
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
  ViewState get effectiveState {
    if (state == ViewState.success && autoDetectEmpty && isDataEmpty(data)) {
      return ViewState.empty;
    }
    return state;
  }

  @override
  Widget build(BuildContext context) {
    final resolvedTheme = context.stateViewTheme.merge(theme);
    final duration = animationDuration == const Duration(milliseconds: 300)
        ? resolvedTheme.animationDuration
        : animationDuration;
    final curve = animationCurve == Curves.easeInOut
        ? resolvedTheme.animationCurve
        : animationCurve;

    final content = _buildStateContent(context, effectiveState);

    final transitioned = StateTransitionWrapper(
      transitionKey: effectiveState,
      transition: transition,
      duration: duration,
      curve: curve,
      animate: animateTransitions,
      child: content,
    );

    if (overlayLoading &&
        state == ViewState.loading &&
        data != null &&
        builder != null) {
      return Stack(
        alignment: Alignment.center,
        children: [
          _buildSuccess(context),
          ColoredBox(
            color: Colors.black.withValues(alpha: 0.08),
            child: SizedBox.expand(
              child: loading ?? StateLoading.adaptive(),
            ),
          ),
        ],
      );
    }

    return transitioned;
  }

  Widget _buildStateContent(BuildContext context, ViewState resolved) {
    switch (resolved) {
      case ViewState.idle:
        return idle ?? const SizedBox.shrink();
      case ViewState.loading:
        return loading ?? StateLoading.adaptive();
      case ViewState.empty:
        return empty ?? StateEmpty.noData(onAction: onRetry);
      case ViewState.error:
        return errorBuilder?.call(context, error) ??
            StateError.unknown(onRetry: onRetry, error: error);
      case ViewState.success:
        return _buildSuccess(context);
    }
  }

  Widget _buildSuccess(BuildContext context) {
    final success = _buildSuccessIfPossible(context);
    if (onRefresh != null) {
      return RefreshIndicator(
        onRefresh: onRefresh!,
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

  Widget _buildSuccessIfPossible(BuildContext context) {
    final build = builder;
    if (build == null || data == null) {
      return const SizedBox.shrink();
    }
    return build(context, data as T);
  }
}

/// [StateView] driven by a [StateController].
///
/// ```dart
/// ControlledStateView<List<Item>>(
///   controller: controller,
///   builder: (context, items) => ItemList(items: items),
/// )
/// ```
class ControlledStateView<T> extends StatefulWidget {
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

  final Widget Function(BuildContext context, T data)? builder;
  final Widget? loading;
  final Widget? empty;
  final Widget Function(BuildContext context, Object? error)? errorBuilder;
  final Widget? idle;
  final bool autoDetectEmpty;
  final bool overlayLoading;
  final bool animateTransitions;
  final Duration animationDuration;
  final Curve animationCurve;
  final VoidCallback? onRetry;
  final Future<void> Function()? onRefresh;
  final StateTransition transition;
  final StateViewTheme? theme;

  @override
  State<ControlledStateView<T>> createState() => _ControlledStateViewState<T>();
}

class _ControlledStateViewState<T> extends State<ControlledStateView<T>> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant ControlledStateView<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      widget.controller.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }

  void _onControllerChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return StateView<T>(
      state: c.state,
      data: c.data,
      error: c.failure,
      builder: widget.builder,
      loading: widget.loading,
      empty: widget.empty,
      errorBuilder: widget.errorBuilder,
      idle: widget.idle,
      autoDetectEmpty: widget.autoDetectEmpty,
      overlayLoading: widget.overlayLoading,
      animateTransitions: widget.animateTransitions,
      animationDuration: widget.animationDuration,
      animationCurve: widget.animationCurve,
      onRetry: widget.onRetry,
      onRefresh: widget.onRefresh,
      transition: widget.transition,
      theme: widget.theme,
    );
  }
}
