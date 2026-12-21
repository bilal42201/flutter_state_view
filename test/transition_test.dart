import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_view/smart_state_view.dart';

void main() {
  Widget buildFor(StateTransition transition) {
    ViewState state = ViewState.loading;
    String? data;

    return MaterialApp(
      home: StatefulBuilder(
        builder: (context, setState) {
          return Scaffold(
            body: StateView<String>(
              state: state,
              data: data,
              transition: transition,
              animateTransitions: true,
              builder: (context, value) => Text(value),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () => setState(() {
                state = ViewState.success;
                data = 'done';
              }),
            ),
          );
        },
      ),
    );
  }

  for (final transition in StateTransition.values) {
    testWidgets('transition $transition uses expected animation widgets', (
      tester,
    ) async {
      await tester.pumpWidget(buildFor(transition));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      expect(find.text('done'), findsOneWidget);

      switch (transition) {
        case StateTransition.none:
          expect(find.byType(AnimatedSwitcher), findsNothing);
          break;
        case StateTransition.fade:
          expect(find.byType(FadeTransition), findsWidgets);
          break;
        case StateTransition.scale:
          expect(find.byType(ScaleTransition), findsWidgets);
          break;
        case StateTransition.slide:
          expect(find.byType(SlideTransition), findsWidgets);
          break;
        case StateTransition.size:
          expect(find.byType(SizeTransition), findsWidgets);
          break;
        case StateTransition.switcher:
          expect(find.byType(AnimatedSwitcher), findsWidgets);
          expect(
            find.byType(FadeTransition).evaluate().isNotEmpty ||
                find.byType(ScaleTransition).evaluate().isNotEmpty,
            isTrue,
          );
          break;
      }
    });
  }
}
