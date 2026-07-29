import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_view/flutter_state_view.dart';

void main() {
  test('waiting without data is loading', () {
    const snapshot = AsyncSnapshot<String>.waiting();
    expect(snapshot.toViewState(), ViewState.loading);
  });

  test('error snapshot maps to error', () {
    final snapshot = AsyncSnapshot<String>.withError(
      ConnectionState.done,
      Exception('x'),
      StackTrace.empty,
    );
    expect(snapshot.toViewState(), ViewState.error);
  });

  test('data snapshot maps to success or empty', () {
    expect(
      const AsyncSnapshot<String>.withData(ConnectionState.done, 'hi')
          .toViewState(),
      ViewState.success,
    );
    expect(
      const AsyncSnapshot<List<int>>.withData(ConnectionState.done, <int>[])
          .toViewState(),
      ViewState.empty,
    );
  });
}
