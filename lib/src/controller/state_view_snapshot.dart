import 'package:flutter/foundation.dart';
import 'package:flutter_state_view/src/enums/view_state.dart';

/// Immutable state held by [StateController].
@immutable
class StateViewSnapshot<T> {
  /// Creates a snapshot.
  const StateViewSnapshot({
    required this.state,
    this.data,
    this.error,
  });

  /// Current [ViewState].
  final ViewState state;

  /// Success or empty payload.
  final T? data;

  /// Error when [state] is [ViewState.error].
  final Object? error;

  /// Returns a copy with the given fields replaced.
  StateViewSnapshot<T> copyWith({
    ViewState? state,
    T? data,
    Object? error,
    bool clearData = false,
    bool clearError = false,
  }) {
    return StateViewSnapshot<T>(
      state: state ?? this.state,
      data: clearData ? null : (data ?? this.data),
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is StateViewSnapshot<T> &&
        other.state == state &&
        other.data == data &&
        other.error == error;
  }

  @override
  int get hashCode => Object.hash(state, data, error);
}
