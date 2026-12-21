import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_view/smart_state_view.dart';

void main() {
  testWidgets('overlayLoading retains last success UI', (tester) async {
    late ViewState state;
    late List<String> items;

    Widget build() {
      return MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: StateView<List<String>>(
                state: state,
                data: items,
                overlayLoading: true,
                builder: (context, data) => Text('items:${data.first}'),
                loading: StateLoading.material(),
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  setState(() => state = ViewState.loading);
                },
              ),
            );
          },
        ),
      );
    }

    items = ['A'];
    state = ViewState.success;
    await tester.pumpWidget(build());
    expect(find.text('items:A'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();

    // Success content should still be visible under the loading overlay.
    expect(find.text('items:A'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
