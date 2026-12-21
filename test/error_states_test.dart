import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_view/smart_state_view.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('StateError', () {
    testWidgets('network shows icon + default text + retry', (tester) async {
      await tester.pumpWidget(_wrap(StateError.network(onRetry: () {})));
      expect(find.byIcon(Icons.cloud_off_rounded), findsOneWidget);
      expect(find.text('Connection problem'), findsOneWidget);
      expect(
        find.text('Unable to reach the server. Check your connection.'),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('server shows icon + default text + retry', (tester) async {
      await tester.pumpWidget(_wrap(StateError.server(onRetry: () {})));
      expect(find.byIcon(Icons.dns_outlined), findsOneWidget);
      expect(find.text('Something went wrong'), findsOneWidget);
      expect(
        find.text('The server returned an error. Please try again.'),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('timeout shows icon + default text + retry', (tester) async {
      await tester.pumpWidget(_wrap(StateError.timeout(onRetry: () {})));
      expect(find.byIcon(Icons.timer_off_outlined), findsOneWidget);
      expect(find.text('Request timed out'), findsOneWidget);
      expect(
        find.text('The request took too long. Please try again.'),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('permission shows icon + default text + retry', (tester) async {
      await tester.pumpWidget(_wrap(StateError.permission(onRetry: () {})));
      expect(find.byIcon(Icons.block_rounded), findsOneWidget);
      expect(find.text('Permission denied'), findsOneWidget);
      expect(
        find.text('This feature requires permission you have not granted.'),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('unknown shows icon + default text + retry', (tester) async {
      await tester.pumpWidget(_wrap(StateError.unknown(onRetry: () {})));
      expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
      expect(find.text('Unexpected error'), findsOneWidget);
      expect(
        find.text('Something went wrong. Please try again.'),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
    });
  });
}
