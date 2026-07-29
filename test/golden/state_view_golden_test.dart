import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_view/flutter_state_view.dart';

void main() {
  Widget frame(Widget child) {
    return MaterialApp(
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
      home: Scaffold(body: SizedBox(width: 960, height: 540, child: child)),
    );
  }

  testWidgets('loading state golden', (tester) async {
    await tester.pumpWidget(
      frame(
        StateView<void>(
          state: ViewState.loading,
          loading: StateLoading.shimmer(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/state_view_loading.png'),
    );
  });

  testWidgets('success state golden', (tester) async {
    await tester.pumpWidget(
      frame(
        StateView<List<String>>(
          state: ViewState.success,
          data: const ['Alpha', 'Beta', 'Gamma'],
          builder: (context, data) => ListView(
            children: data.map((e) => ListTile(title: Text(e))).toList(),
          ),
        ),
      ),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/state_view_success.png'),
    );
  });

  testWidgets('empty state golden', (tester) async {
    await tester.pumpWidget(
      frame(
        StateView<List<String>>(
          state: ViewState.success,
          data: const [],
          builder: (context, data) => const SizedBox.shrink(),
        ),
      ),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/state_view_empty.png'),
    );
  });

  testWidgets('error state golden', (tester) async {
    await tester.pumpWidget(
      frame(
        StateView<void>(
          state: ViewState.error,
          onRetry: () {},
        ),
      ),
    );
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/state_view_error.png'),
    );
  });

  testWidgets('overlay loading state golden', (tester) async {
    await tester.pumpWidget(
      frame(
        StateView<List<String>>(
          state: ViewState.success,
          data: const ['Cached 1', 'Cached 2'],
          builder: (context, data) => ListView(
            children: data.map((e) => ListTile(title: Text(e))).toList(),
          ),
        ),
      ),
    );
    await tester.pumpWidget(
      frame(
        StateView<List<String>>(
          state: ViewState.loading,
          data: const ['Cached 1', 'Cached 2'],
          overlayLoading: true,
          loading: StateLoading.shimmer(),
          builder: (context, data) => ListView(
            children: data.map((e) => ListTile(title: Text(e))).toList(),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    await expectLater(
      find.byType(Scaffold),
      matchesGoldenFile('goldens/state_view_overlay_loading.png'),
    );
  });
}
