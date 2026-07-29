import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:state_view/state_view.dart';

void main() {
  testWidgets('fade transition between states', (tester) async {
    ViewState state = ViewState.loading;
    String? data;

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: StateView<String>(
                state: state,
                data: data,
                transition: StateTransition.fade,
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
      ),
    );

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(find.byType(AnimatedSwitcher), findsOneWidget);
    expect(find.text('done'), findsOneWidget);
  });
}
