import 'package:flutter/foundation.dart';
import 'package:flutter_state_view/src/controller/state_view_snapshot.dart';
import 'package:flutter_state_view/src/enums/view_state.dart';

/// Holds [ViewState] and optional data for [ControlledStateView].
///
/// Backed by a [ValueNotifier] ([value] / [StateViewSnapshot]). Use with Bloc,
/// Riverpod, Provider, or any pattern that can call methods on this controller.
///
/// ```dart
/// final controller = StateController<List<User>>();
/// controller.loading();
/// controller.success(users);
/// ```
class StateController<T> extends ValueNotifier<StateViewSnapshot<T>> {
  /// Creates a controller in [ViewState.idle].
  StateController({
    ViewState initialState = ViewState.idle,
    T? initialData,
    Object? initialError,
  }) : super(
          StateViewSnapshot<T>(
            state: initialState,
            data: initialData,
            error: initialError,
          ),
        );

  /// Current [ViewState].
  ViewState get state => value.state;

  /// Data associated with [ViewState.success] or [ViewState.empty].
  T? get data => value.data;

  /// Error object when [state] is [ViewState.error].
  ///
  /// Read from [value.error]. Set via [error].
  Object? get failure => value.error;

  /// Sets [ViewState.loading].
  void loading() {
    value = value.copyWith(
      state: ViewState.loading,
      clearError: true,
    );
  }

  /// Sets [ViewState.success] with [data].
  void success(T data) {
    value = StateViewSnapshot<T>(
      state: ViewState.success,
      data: data,
    );
  }

  /// Sets [ViewState.empty], optionally preserving [data].
  void empty([T? data]) {
    value = StateViewSnapshot<T>(
      state: ViewState.empty,
      data: data,
    );
  }

  /// Sets [ViewState.error] with [error].
  void error(Object? error) {
    value = StateViewSnapshot<T>(
      state: ViewState.error,
      error: error,
      data: value.data,
    );
  }

  /// Sets [ViewState.idle].
  void idle() {
    value = value.copyWith(
      state: ViewState.idle,
      clearError: true,
    );
  }
}
