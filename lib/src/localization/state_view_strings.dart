import 'package:flutter/widgets.dart';

/// Default English strings for built-in empty and error widgets.
///
/// Override via [StateViewLocalizations] to support additional locales.
class StateViewStrings {
  const StateViewStrings({
    this.retry = 'Try again',
    this.noDataTitle = 'No data yet',
    this.noDataSubtitle = 'When content is available, it will appear here.',
    this.noInternetTitle = 'No connection',
    this.noInternetSubtitle = 'Check your network settings and try again.',
    this.noOrdersTitle = 'No orders',
    this.noOrdersSubtitle = 'Your orders will show up here.',
    this.noMessagesTitle = 'No messages',
    this.noMessagesSubtitle = 'Start a conversation to see messages here.',
    this.noNotificationsTitle = 'No notifications',
    this.noNotificationsSubtitle = "You're all caught up.",
    this.noSearchResultsTitle = 'No results',
    this.noSearchResultsSubtitle = 'Try a different search term.',
    this.noFavoritesTitle = 'No favorites',
    this.noFavoritesSubtitle = 'Save items you love to find them quickly.',
    this.cartEmptyTitle = 'Your cart is empty',
    this.cartEmptySubtitle = 'Add items to get started.',
    this.paymentTitle = 'Payment unavailable',
    this.paymentSubtitle = 'We could not process payment right now.',
    this.locationTitle = 'Location needed',
    this.locationSubtitle = 'Enable location to continue.',
    this.cameraTitle = 'Camera access',
    this.cameraSubtitle = 'Allow camera access to take photos.',
    this.galleryTitle = 'Nothing here',
    this.gallerySubtitle = 'Photos and videos will appear here.',
    this.permissionTitle = 'Permission required',
    this.permissionSubtitle = 'Grant permission to use this feature.',
    this.networkErrorTitle = 'Connection problem',
    this.networkErrorSubtitle =
        'Unable to reach the server. Check your connection.',
    this.serverErrorTitle = 'Something went wrong',
    this.serverErrorSubtitle =
        'The server returned an error. Please try again.',
    this.timeoutTitle = 'Request timed out',
    this.timeoutSubtitle = 'The request took too long. Please try again.',
    this.permissionErrorTitle = 'Permission denied',
    this.permissionErrorSubtitle =
        'This feature requires permission you have not granted.',
    this.unknownErrorTitle = 'Unexpected error',
    this.unknownErrorSubtitle = 'Something went wrong. Please try again.',
    this.loadingSemanticsLabel = 'Loading',
    this.errorSemanticsLabel = 'Error',
    this.emptySemanticsLabel = 'Empty',
  });

  final String retry;
  final String noDataTitle;
  final String noDataSubtitle;
  final String noInternetTitle;
  final String noInternetSubtitle;
  final String noOrdersTitle;
  final String noOrdersSubtitle;
  final String noMessagesTitle;
  final String noMessagesSubtitle;
  final String noNotificationsTitle;
  final String noNotificationsSubtitle;
  final String noSearchResultsTitle;
  final String noSearchResultsSubtitle;
  final String noFavoritesTitle;
  final String noFavoritesSubtitle;
  final String cartEmptyTitle;
  final String cartEmptySubtitle;
  final String paymentTitle;
  final String paymentSubtitle;
  final String locationTitle;
  final String locationSubtitle;
  final String cameraTitle;
  final String cameraSubtitle;
  final String galleryTitle;
  final String gallerySubtitle;
  final String permissionTitle;
  final String permissionSubtitle;
  final String networkErrorTitle;
  final String networkErrorSubtitle;
  final String serverErrorTitle;
  final String serverErrorSubtitle;
  final String timeoutTitle;
  final String timeoutSubtitle;
  final String permissionErrorTitle;
  final String permissionErrorSubtitle;
  final String unknownErrorTitle;
  final String unknownErrorSubtitle;
  final String loadingSemanticsLabel;
  final String errorSemanticsLabel;
  final String emptySemanticsLabel;

  static const StateViewStrings en = StateViewStrings();
}

/// Inherited widget that supplies localized strings to [StateView] descendants.
class StateViewLocalizations extends InheritedWidget {
  /// Creates localizations for the subtree.
  const StateViewLocalizations({
    required this.strings,
    required super.child,
    super.key,
  });

  /// Localized strings for built-in widgets.
  final StateViewStrings strings;

  /// Returns [StateViewStrings] from context, or English defaults.
  static StateViewStrings of(BuildContext context) {
    final inherited = context
        .dependOnInheritedWidgetOfExactType<StateViewLocalizations>();
    return inherited?.strings ?? StateViewStrings.en;
  }

  @override
  bool updateShouldNotify(StateViewLocalizations oldWidget) {
    return strings != oldWidget.strings;
  }
}
