import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_view/smart_state_view.dart';

void main() {
  test(
    'watchState forwards the original failure to the error callback',
    () async {
      final failure = Exception('offline');
      final states = <ViewState>[];
      Object? observed;
      final result = await Future<int>.error(failure).watchState(
        onState: (state, {data, error}) {
          states.add(state);
          observed = error;
        },
      );

      expect(states, [ViewState.loading, ViewState.error]);
      expect(observed, same(failure));
      expect(result, isNull);
    },
  );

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
      const AsyncSnapshot<String>.withData(
        ConnectionState.done,
        'hi',
      ).toViewState(),
      ViewState.success,
    );
    expect(
      const AsyncSnapshot<List<int>>.withData(
        ConnectionState.done,
        <int>[],
      ).toViewState(),
      ViewState.empty,
    );
  });
}
