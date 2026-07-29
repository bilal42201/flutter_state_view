import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:state_view/state_view.dart';

void main() {
  testWidgets('success state golden', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
        home: Scaffold(
          body: StateView<List<String>>(
            state: ViewState.success,
            data: const ['Alpha', 'Beta'],
            builder: (context, data) => ListView(
              children: data.map(Text.new).toList(),
            ),
          ),
        ),
      ),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/state_view_success.png'),
    );
  });
}
