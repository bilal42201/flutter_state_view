import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_view/flutter_state_view.dart';

Widget _wrap<T>(StateView<T> view) {
  return MaterialApp(home: Scaffold(body: view));
}

void main() {
  group('autoDetectEmpty (extra)', () {
    testWidgets('success empty Set becomes ViewState.empty', (tester) async {
      await tester.pumpWidget(
        _wrap(
          StateView<Set<int>>(
            state: ViewState.success,
            data: const <int>{},
            builder: (context, data) => Text('size:${data.length}'),
            empty: const Text('empty-set'),
          ),
        ),
      );
      expect(find.text('empty-set'), findsOneWidget);
    });

    testWidgets('success empty Iterable becomes ViewState.empty', (tester) async {
      await tester.pumpWidget(
        _wrap(
          StateView<Iterable<int>>(
            state: ViewState.success,
            data: const [],
            builder: (context, data) => Text('len:${data.length}'),
            empty: const Text('empty-iterable'),
          ),
        ),
      );
      expect(find.text('empty-iterable'), findsOneWidget);
    });
  });
}

