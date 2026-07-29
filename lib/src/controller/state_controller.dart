import 'package:flutter/foundation.dart';
import 'package:state_view/src/enums/view_state.dart';

/// Holds [ViewState] and optional data for [ControlledStateView].
///
/// Use with Bloc, Riverpod, Provider, or any pattern that can call methods on
/// this controller.
///
/// ```dart
/// final controller = StateController<List<User>>();
/// controller.loading();
/// // later
/// controller.success(users);
/// ```
class StateController<T> extends ChangeNotifier {
  /// Creates a controller in [ViewState.idle].
  StateController({
    ViewState initialState = ViewState.idle,
    T? initialData,
    Object? initialError,
  })  : _state = initialState,
        _data = initialData,
        _error = initialError;

  ViewState _state;
  T? _data;
  Object? _error;

  /// Current view state.
  ViewState get state => _state;

  /// Data associated with [ViewState.success] or [ViewState.empty].
  T? get data => _data;

  /// Error object when [state] is [ViewState.error].
  ///
  /// Set via [error].
  Object? get failure => _error;

  /// Sets [ViewState.loading].
  void loading() => _update(ViewState.loading);

  /// Sets [ViewState.success] with [data].
  void success(T data) {
    _data = data;
    _error = null;
    _state = ViewState.success;
    notifyListeners();
  }

  /// Sets [ViewState.empty], optionally preserving [data].
  void empty([T? data]) {
    _data = data;
    _error = null;
    _state = ViewState.empty;
    notifyListeners();
  }

  /// Sets [ViewState.error] with [error].
  void error(Object? error) {
    _error = error;
    _state = ViewState.error;
    notifyListeners();
  }

  /// Sets [ViewState.idle].
  void idle() => _update(ViewState.idle);

  void _update(ViewState newState) {
    _state = newState;
    if (newState != ViewState.error) {
      _error = null;
    }
    notifyListeners();
  }
}
