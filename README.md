# state_view

[![pub package](https://img.shields.io/pub/v/state_view.svg)](https://pub.dev/packages/state_view)

**state_view** is a production-ready Flutter package for declarative async UI: **loading**, **success**, **empty**, **error**, and **idle**—with beautiful defaults, smooth transitions, and full customization.

Stop hand-writing `if (loading) … if (error) …` blocks. Describe your state once and let **state_view** render the right UI.

## Features

- **Single widget** — `StateView<T>` switches on `ViewState`
- **Generic data** — `List`, `Map`, models, primitives—no casting
- **Auto empty detection** — empty lists/maps/strings become `ViewState.empty`
- **Built-in UX** — loading, empty, and error collections
- **Animations** — fade, scale, slide, size, switcher, or none
- **Overlay loading** — spinner over existing content while refreshing
- **Pull to refresh** — optional `RefreshIndicator` on success
- **Controller** — `StateController<T>` + `ControlledStateView<T>`
- **Framework agnostic** — works with Bloc, Riverpod, Provider, GetX, Futures, Streams
- **Theming** — `StateViewTheme` + `ThemeExtension`
- **Accessibility** — semantics labels on built-in states
- **Localization-ready** — `StateViewLocalizations` with English defaults

## Installation

```yaml
dependencies:
  state_view: ^0.1.0
```

```bash
flutter pub get
```

## Quick start

```dart
import 'package:state_view/state_view.dart';

StateView<List<User>>(
  state: viewState,
  data: users,
  onRetry: loadUsers,
  builder: (context, users) => UserList(users: users),
)
```

## Controller example

```dart
final controller = StateController<List<User>>();

ControlledStateView<List<User>>(
  controller: controller,
  onRetry: loadUsers,
  builder: (context, users) => UserList(users: users),
);

// From your repository / bloc / notifier:
controller.loading();
controller.success(users);
controller.error(error);
```

## Customization

```dart
StateView<Order>(
  state: ViewState.error,
  error: failure,
  loading: StateLoading.shimmer(),
  empty: StateEmpty.cart(onAction: openShop),
  errorBuilder: (context, error) => StateError.network(
    onRetry: loadOrder,
    error: error,
  ),
  transition: StateTransition.slide,
  theme: const StateViewTheme(spacing: 20),
  builder: (context, order) => OrderDetails(order),
)
```

## Animations

Set `transition: StateTransition.fade` (or `scale`, `slide`, `size`, `switcher`, `none`) and toggle `animateTransitions`.

## Theming

```dart
MaterialApp(
  theme: ThemeData(
    extensions: const [
      StateViewThemeExtension(
        data: StateViewTheme(
          borderRadius: 16,
          animationDuration: Duration(milliseconds: 250),
        ),
      ),
    ],
  ),
);
```

## Example app

```bash
cd example
flutter run
```

## Roadmap

- Pagination
- Offline mode
- AI empty states
- State inspector / DevTools
- Code generation
- Skeleton builder
- Cached success data

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT — see [LICENSE](LICENSE).
