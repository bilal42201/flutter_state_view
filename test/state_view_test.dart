import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_view/flutter_state_view.dart';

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

    testWidgets('auto empty for map and string', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<String>(
            state: ViewState.success,
            data: '',
            builder: (context, data) => Text(data),
            empty: const Text('empty-str'),
          ),
        ),
      );
      expect(find.text('empty-str'), findsOneWidget);

      await tester.pumpWidget(
        wrap(
          StateView<Map<String, int>>(
            state: ViewState.success,
            data: const {},
            builder: (context, data) => const Text('map'),
            empty: const Text('empty-map'),
          ),
        ),
      );
      expect(find.text('empty-map'), findsOneWidget);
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

    testWidgets('custom error builder', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<void>(
            state: ViewState.error,
            error: 'x',
            errorBuilder: (context, error) => Text('err:$error'),
          ),
        ),
      );
      expect(find.text('err:x'), findsOneWidget);
    });

    testWidgets('custom loading and empty', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<void>(
            state: ViewState.loading,
            loading: const Text('custom-load'),
          ),
        ),
      );
      expect(find.text('custom-load'), findsOneWidget);

      await tester.pumpWidget(
        wrap(
          StateView<void>(
            state: ViewState.empty,
            empty: const Text('custom-empty'),
          ),
        ),
      );
      expect(find.text('custom-empty'), findsOneWidget);
    });

    testWidgets('overlay loading keeps list without builder requirement',
        (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<List<String>>(
            state: ViewState.success,
            data: const ['item'],
            builder: (context, data) => Text(data.first),
          ),
        ),
      );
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

    testWidgets('refresh wraps scrollable', (tester) async {
      await tester.pumpWidget(
        wrap(
          StateView<List<String>>(
            state: ViewState.success,
            data: const ['a'],
            onRefresh: () async {},
            builder: (context, data) => ListView(
              children: data.map(Text.new).toList(),
            ),
          ),
        ),
      );
      expect(find.byType(RefreshIndicator), findsOneWidget);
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

    testWidgets('idle by default shows nothing', (tester) async {
      await tester.pumpWidget(
        wrap(
          const StateView<void>(
            state: ViewState.idle,
          ),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byType(Icon), findsNothing);
      expect(find.textContaining('No data'), findsNothing);
    });
  });
}
