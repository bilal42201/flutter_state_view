import 'package:flutter/material.dart';
import 'package:flutter_state_view/src/localization/state_view_strings.dart';
import 'package:flutter_state_view/src/theme/state_view_theme.dart';

/// Built-in error states with optional retry.
abstract final class StateError {
  /// Network connectivity or reachability failure.
  static Widget network({
    String? title,
    String? subtitle,
    VoidCallback? onRetry,
    Object? error,
  }) =>
      _StateErrorLayout(
        icon: Icons.cloud_off_rounded,
        titleKey: (s) => title ?? s.networkErrorTitle,
        subtitleKey: (s) => subtitle ?? s.networkErrorSubtitle,
        onRetry: onRetry,
        error: error,
      );

  static Widget server({
    String? title,
    String? subtitle,
    VoidCallback? onRetry,
    Object? error,
  }) =>
      _StateErrorLayout(
        icon: Icons.dns_outlined,
        titleKey: (s) => title ?? s.serverErrorTitle,
        subtitleKey: (s) => subtitle ?? s.serverErrorSubtitle,
        onRetry: onRetry,
        error: error,
      );

  static Widget timeout({
    String? title,
    String? subtitle,
    VoidCallback? onRetry,
    Object? error,
  }) =>
      _StateErrorLayout(
        icon: Icons.timer_off_outlined,
        titleKey: (s) => title ?? s.timeoutTitle,
        subtitleKey: (s) => subtitle ?? s.timeoutSubtitle,
        onRetry: onRetry,
        error: error,
      );

  static Widget permission({
    String? title,
    String? subtitle,
    VoidCallback? onRetry,
    Object? error,
  }) =>
      _StateErrorLayout(
        icon: Icons.block_rounded,
        titleKey: (s) => title ?? s.permissionErrorTitle,
        subtitleKey: (s) => subtitle ?? s.permissionErrorSubtitle,
        onRetry: onRetry,
        error: error,
      );

  static Widget unknown({
    String? title,
    String? subtitle,
    VoidCallback? onRetry,
    Object? error,
  }) =>
      _StateErrorLayout(
        icon: Icons.error_outline_rounded,
        titleKey: (s) => title ?? s.unknownErrorTitle,
        subtitleKey: (s) => subtitle ?? s.unknownErrorSubtitle,
        onRetry: onRetry,
        error: error,
      );
}

class _StateErrorLayout extends StatelessWidget {
  const _StateErrorLayout({
    required this.icon,
    required this.titleKey,
    required this.subtitleKey,
    this.onRetry,
    this.error,
  });

  final IconData icon;
  final String Function(StateViewStrings) titleKey;
  final String Function(StateViewStrings) subtitleKey;
  final VoidCallback? onRetry;
  final Object? error;

  @override
  Widget build(BuildContext context) {
    final strings = StateViewLocalizations.of(context);
    final theme = context.stateViewTheme;
    final width = MediaQuery.sizeOf(context).width;
    final maxContentWidth = width > 600 ? 420.0 : double.infinity;
    final padding = width > 600 ? 32.0 : 24.0;
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      label: strings.errorSemanticsLabel,
      liveRegion: true,
      child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer.withValues(alpha: 0.35),
                      borderRadius:
                          BorderRadius.circular(theme.borderRadius * 2),
                    ),
                    child: Icon(
                      icon,
                      size: 56,
                      color: colorScheme.error,
                    ),
                  ),
                  SizedBox(height: theme.spacing * 1.5),
                  Text(
                    titleKey(strings),
                    style:
                        theme.titleStyle?.copyWith(color: colorScheme.error),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: theme.spacing * 0.5),
                  Text(
                    subtitleKey(strings),
                    style: theme.subtitleStyle,
                    textAlign: TextAlign.center,
                  ),
                  if (onRetry != null) ...[
                    SizedBox(height: theme.spacing * 1.5),
                    FilledButton.tonal(
                      style: theme.buttonStyle,
                      onPressed: onRetry,
                      child: Text(strings.retry),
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
