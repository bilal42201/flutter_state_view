import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_state_view/src/enums/view_state.dart';

/// Maps [AsyncSnapshot] connection state to [ViewState] without extra packages.
extension AsyncSnapshotViewStateX<T> on AsyncSnapshot<T> {
  /// Converts this snapshot to a [ViewState] for use with [StateView].
  ViewState toViewState({bool treatEmptyAsEmpty = true}) {
    if (connectionState == ConnectionState.waiting && !hasData) {
      return ViewState.loading;
    }
    if (hasError) {
      return ViewState.error;
    }
    if (hasData) {
      final value = data;
      if (treatEmptyAsEmpty) {
        if (value == null) {
          return ViewState.empty;
        }
        if (value is String && value.isEmpty) {
          return ViewState.empty;
        }
        if (value is Iterable && value.isEmpty) {
          return ViewState.empty;
        }
        if (value is Map && value.isEmpty) {
          return ViewState.empty;
        }
      }
      return ViewState.success;
    }
    return ViewState.idle;
  }
}

/// Helpers for wiring [Future] and [Stream] results to [ViewState].
extension FutureViewStateX<T> on Future<T> {
  /// Runs this future and reports state transitions via [onState].
  Future<T?> watchState({
    required void Function(ViewState state, {T? data, Object? error}) onState,
  }) async {
    onState(ViewState.loading);
    try {
      final result = await this;
      onState(ViewState.success, data: result);
      return result;
    } catch (e, st) {
      onState(ViewState.error, error: st);
      return null;
    }
  }
}
