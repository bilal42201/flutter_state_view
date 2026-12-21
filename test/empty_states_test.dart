import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_state_view/smart_state_view.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('StateEmpty', () {
    testWidgets('noData shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noData()));
      expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
      expect(find.text('No data yet'), findsOneWidget);
      expect(
        find.text('When content is available, it will appear here.'),
        findsOneWidget,
      );
    });

    testWidgets('noInternet shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noInternet()));
      expect(find.byIcon(Icons.wifi_off_rounded), findsOneWidget);
      expect(find.text('No connection'), findsOneWidget);
      expect(
        find.text('Check your network settings and try again.'),
        findsOneWidget,
      );
    });

    testWidgets('noOrders shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noOrders()));
      expect(find.byIcon(Icons.receipt_long_outlined), findsOneWidget);
      expect(find.text('No orders'), findsOneWidget);
      expect(find.text('Your orders will show up here.'), findsOneWidget);
    });

    testWidgets('noMessages shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noMessages()));
      expect(find.byIcon(Icons.chat_bubble_outline_rounded), findsOneWidget);
      expect(find.text('No messages'), findsOneWidget);
      expect(
        find.text('Start a conversation to see messages here.'),
        findsOneWidget,
      );
    });

    testWidgets('noNotifications shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noNotifications()));
      expect(find.byIcon(Icons.notifications_none_rounded), findsOneWidget);
      expect(find.text('No notifications'), findsOneWidget);
      expect(find.text("You're all caught up."), findsOneWidget);
    });

    testWidgets('noSearchResults shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noSearchResults()));
      expect(find.byIcon(Icons.search_off_rounded), findsOneWidget);
      expect(find.text('No results'), findsOneWidget);
      expect(find.text('Try a different search term.'), findsOneWidget);
    });

    testWidgets('noFavorites shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.noFavorites()));
      expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
      expect(find.text('No favorites'), findsOneWidget);
      expect(
        find.text('Save items you love to find them quickly.'),
        findsOneWidget,
      );
    });

    testWidgets('cart shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.cart()));
      expect(find.byIcon(Icons.shopping_cart_outlined), findsOneWidget);
      expect(find.text('Your cart is empty'), findsOneWidget);
      expect(find.text('Add items to get started.'), findsOneWidget);
    });

    testWidgets('payment shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.payment()));
      expect(find.byIcon(Icons.payment_outlined), findsOneWidget);
      expect(find.text('Payment unavailable'), findsOneWidget);
      expect(
        find.text('We could not process payment right now.'),
        findsOneWidget,
      );
    });

    testWidgets('location shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.location()));
      expect(find.byIcon(Icons.location_off_outlined), findsOneWidget);
      expect(find.text('Location needed'), findsOneWidget);
      expect(find.text('Enable location to continue.'), findsOneWidget);
    });

    testWidgets('camera shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.camera()));
      expect(find.byIcon(Icons.photo_camera_outlined), findsOneWidget);
      expect(find.text('Camera access'), findsOneWidget);
      expect(find.text('Allow camera access to take photos.'), findsOneWidget);
    });

    testWidgets('gallery shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.gallery()));
      expect(find.byIcon(Icons.photo_library_outlined), findsOneWidget);
      expect(find.text('Nothing here'), findsOneWidget);
      expect(find.text('Photos and videos will appear here.'), findsOneWidget);
    });

    testWidgets('permission shows icon + default text', (tester) async {
      await tester.pumpWidget(_wrap(StateEmpty.permission()));
      expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);
      expect(find.text('Permission required'), findsOneWidget);
      expect(
        find.text('Grant permission to use this feature.'),
        findsOneWidget,
      );
    });

    testWidgets('shows action button when onAction is provided', (
      tester,
    ) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(StateEmpty.noData(onAction: () => tapped = true)),
      );
      expect(find.text('Try again'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      expect(tapped, isTrue);
    });
  });
}
