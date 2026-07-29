import 'package:flutter/material.dart';
import 'package:flutter_state_view/src/localization/state_view_strings.dart';
import 'package:flutter_state_view/src/theme/state_view_theme.dart';

/// Built-in empty state layouts for common product scenarios.
abstract final class StateEmpty {
  /// Generic no-data state.
  static Widget noData({
    String? title,
    String? subtitle,
    Widget? illustration,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.inbox_outlined,
        titleKey: (s) => title ?? s.noDataTitle,
        subtitleKey: (s) => subtitle ?? s.noDataSubtitle,
        illustration: illustration,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget noInternet({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.wifi_off_rounded,
        titleKey: (s) => title ?? s.noInternetTitle,
        subtitleKey: (s) => subtitle ?? s.noInternetSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget noOrders({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.receipt_long_outlined,
        titleKey: (s) => title ?? s.noOrdersTitle,
        subtitleKey: (s) => subtitle ?? s.noOrdersSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget noMessages({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.chat_bubble_outline_rounded,
        titleKey: (s) => title ?? s.noMessagesTitle,
        subtitleKey: (s) => subtitle ?? s.noMessagesSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget noNotifications({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.notifications_none_rounded,
        titleKey: (s) => title ?? s.noNotificationsTitle,
        subtitleKey: (s) => subtitle ?? s.noNotificationsSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget noSearchResults({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.search_off_rounded,
        titleKey: (s) => title ?? s.noSearchResultsTitle,
        subtitleKey: (s) => subtitle ?? s.noSearchResultsSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget noFavorites({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.favorite_border_rounded,
        titleKey: (s) => title ?? s.noFavoritesTitle,
        subtitleKey: (s) => subtitle ?? s.noFavoritesSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget cart({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.shopping_cart_outlined,
        titleKey: (s) => title ?? s.cartEmptyTitle,
        subtitleKey: (s) => subtitle ?? s.cartEmptySubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget payment({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.payment_outlined,
        titleKey: (s) => title ?? s.paymentTitle,
        subtitleKey: (s) => subtitle ?? s.paymentSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget location({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.location_off_outlined,
        titleKey: (s) => title ?? s.locationTitle,
        subtitleKey: (s) => subtitle ?? s.locationSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget camera({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.photo_camera_outlined,
        titleKey: (s) => title ?? s.cameraTitle,
        subtitleKey: (s) => subtitle ?? s.cameraSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget gallery({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.photo_library_outlined,
        titleKey: (s) => title ?? s.galleryTitle,
        subtitleKey: (s) => subtitle ?? s.gallerySubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );

  static Widget permission({
    String? title,
    String? subtitle,
    VoidCallback? onAction,
    String? actionLabel,
  }) =>
      _StateEmptyLayout(
        icon: Icons.lock_outline_rounded,
        titleKey: (s) => title ?? s.permissionTitle,
        subtitleKey: (s) => subtitle ?? s.permissionSubtitle,
        onAction: onAction,
        actionLabel: actionLabel,
      );
}

class _StateEmptyLayout extends StatelessWidget {
  const _StateEmptyLayout({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
    this.illustration,
    this.onAction,
    this.actionLabel,
  });

  final IconData icon;
  final String Function(StateViewStrings) titleKey;
  final String Function(StateViewStrings) subtitleKey;
  final Widget? illustration;
  final VoidCallback? onAction;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    final strings = StateViewLocalizations.of(context);
    final theme = context.stateViewTheme;
    final width = MediaQuery.sizeOf(context).width;
    final maxContentWidth = width > 600 ? 420.0 : double.infinity;
    final padding = width > 600 ? 32.0 : 24.0;

    return Semantics(
      label: strings.emptySemanticsLabel,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                illustration ??
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: (theme.primaryColor ??
                                Theme.of(context).colorScheme.primary)
                            .withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(theme.borderRadius * 2),
                      ),
                      child: Icon(
                        icon,
                        size: 56,
                        color: theme.primaryColor ??
                            Theme.of(context).colorScheme.primary,
                      ),
                    ),
                SizedBox(height: theme.spacing * 1.5),
                Text(
                  titleKey(strings),
                  style: theme.titleStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: theme.spacing * 0.5),
                Text(
                  subtitleKey(strings),
                  style: theme.subtitleStyle,
                  textAlign: TextAlign.center,
                ),
                if (onAction != null) ...[
                  SizedBox(height: theme.spacing * 1.5),
                  FilledButton(
                    style: theme.buttonStyle,
                    onPressed: onAction,
                    child: Text(actionLabel ?? strings.retry),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
