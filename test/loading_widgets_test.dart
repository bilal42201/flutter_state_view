import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_view/smart_state_view.dart';

Widget _wrap(Widget child, {required TargetPlatform platform}) {
  return MaterialApp(
    theme: ThemeData(platform: platform),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('StateLoading', () {
    testWidgets('material shows CircularProgressIndicator', (tester) async {
      await tester.pumpWidget(
        _wrap(StateLoading.material(), platform: TargetPlatform.android),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('cupertino shows CupertinoActivityIndicator', (tester) async {
      await tester.pumpWidget(
        _wrap(StateLoading.cupertino(), platform: TargetPlatform.iOS),
      );
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
    });

    testWidgets('adaptive uses Cupertino on iOS', (tester) async {
      await tester.pumpWidget(
        _wrap(StateLoading.adaptive(), platform: TargetPlatform.iOS),
      );
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('adaptive uses Material on Android', (tester) async {
      await tester.pumpWidget(
        _wrap(StateLoading.adaptive(), platform: TargetPlatform.android),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byType(CupertinoActivityIndicator), findsNothing);
    });

    testWidgets('skeleton renders placeholder layout', (tester) async {
      await tester.pumpWidget(
        _wrap(
          StateLoading.skeleton(itemCount: 3),
          platform: TargetPlatform.android,
        ),
      );
      expect(find.byType(ListView), findsNothing); // implementation uses Column
      expect(find.byType(Column), findsWidgets); // includes nested columns
    });

    testWidgets('shimmer renders ShaderMask', (tester) async {
      await tester.pumpWidget(
        _wrap(
          StateLoading.shimmer(itemCount: 2),
          platform: TargetPlatform.android,
        ),
      );
      expect(find.byType(ShaderMask), findsOneWidget);
    });

    testWidgets('dots renders dot animation row', (tester) async {
      await tester.pumpWidget(
        _wrap(StateLoading.dots(size: 12), platform: TargetPlatform.android),
      );
      expect(find.byType(Row), findsOneWidget);
    });

    testWidgets('pulse renders animated pulse', (tester) async {
      await tester.pumpWidget(
        _wrap(StateLoading.pulse(size: 44), platform: TargetPlatform.android),
      );
      expect(find.byType(Opacity), findsOneWidget);
    });
  });
}
