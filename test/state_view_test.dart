import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:state_view/state_view.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(home: Scaffold(body: child));
  }

  group('StateView', () {
    testWidgets('shows loading', (tester) async {
      await tester.pumpWidget(
        wrap(
          const StateView<void>(
            state: ViewState.loading,
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows success builder', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<List<String>>(
            state: ViewState.success,
            data: const ['a'],
            builder: (context, data) => Text(data.first),
          ),
        ),
      );
      expect(find.text('a'), findsOneWidget);
    });

    testWidgets('auto empty from success', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<List<String>>(
            state: ViewState.success,
            data: const [],
            builder: (context, data) => Text('${data.length}'),
            empty: const Text('empty'),
          ),
        ),
      );
      expect(find.text('empty'), findsOneWidget);
      expect(find.text('0'), findsNothing);
    });

    testWidgets('shows error with retry', (tester) async {
      var retried = false;
      await tester.pumpWidget(
        wrap(
          StateView<void>(
            state: ViewState.error,
            onRetry: () => retried = true,
          ),
        ),
      );
      await tester.tap(find.text('Try again'));
      expect(retried, isTrue);
    });

    testWidgets('overlay loading keeps list', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<List<String>>(
            state: ViewState.loading,
            data: const ['item'],
            overlayLoading: true,
            builder: (context, data) => Text(data.first),
          ),
        ),
      );
      expect(find.text('item'), findsOneWidget);
    });

    testWidgets('ControlledStateView rebuilds', (tester) async {
      final controller = StateController<List<String>>();
      await tester.pumpWidget(
        wrap(
          ControlledStateView<List<String>>(
            controller: controller,
            builder: (context, data) => Text(data.join(',')),
          ),
        ),
      );
      controller.success(['x']);
      await tester.pump();
      expect(find.text('x'), findsOneWidget);
      controller.dispose();
    });
  });
}
