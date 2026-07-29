import 'package:flutter/widgets.dart';

/// Signature for building success content in [StateView].
typedef StateViewBuilder<T> = Widget Function(BuildContext context, T data);

/// Signature for building error content in [StateView].
typedef StateViewErrorBuilder = Widget Function(
  BuildContext context,
  Object? error,
);
