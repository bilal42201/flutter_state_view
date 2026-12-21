# smart_state_view

[![pub package](https://img.shields.io/pub/v/smart_state_view.svg)](https://pub.dev/packages/smart_state_view)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

**smart_state_view** is a production-ready Flutter package by [**GreeLogix**](https://greelogix.com) for **async state management UI**.

Replace hundreds of lines of `if (loading) … if (error) …` boilerplate with a single, generic widget that handles **loading**, **success**, **empty**, **error**, and **idle** states — with beautiful defaults, smooth transitions, and full customization.

Use `smart_state_view` when you need a clean Flutter solution for:
- loading and skeleton screens
- empty states and no-data UX
- error handling UI with retry
- refresh and overlay loading flows
- reusable async state widgets across Bloc, Riverpod, Provider, GetX, Future, and Stream

---

## Table of Contents

- [Features](#features)
- [Why state_view](#why-smart_state_view)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Quick Start](#quick-start)
- [ViewState Enum](#viewstate-enum)
- [StateView Widget — Full API](#stateview-widget--full-api)
- [Auto Empty Detection](#auto-empty-detection)
- [Built-in Loading Widgets](#built-in-loading-widgets)
- [Built-in Empty Widgets](#built-in-empty-widgets)
- [Built-in Error Widgets](#built-in-error-widgets)
- [StateController — Imperative Control](#statecontroller--imperative-control)
- [ControlledStateView](#controlledstateview)
- [Overlay Loading](#overlay-loading)
- [Pull to Refresh](#pull-to-refresh)
- [Animations & Transitions](#animations--transitions)
- [Theming](#theming)
- [Localization](#localization)
- [Framework Integration](#framework-integration)
- [Project Layout](#project-layout)
- [Running the Example](#running-the-example)
- [Video Walkthrough](#video-walkthrough)
- [API Reference](#api-reference)
- [Roadmap](#roadmap)
- [Contributing](#contributing)
- [More from GreeLogix](#more-from-greelogix)
- [License](#license)

---

## Features

| Feature | Description |
| --- | --- |
| **Single widget** | `StateView<T>` switches UI based on `ViewState` |
| **Generic data** | Works with `List`, `Map`, `String`, models — no casting |
| **Auto empty detection** | Empty `List`, `Map`, `Set`, `Iterable`, `String` → `ViewState.empty` |
| **7 built-in loaders** | `material`, `cupertino`, `adaptive`, `skeleton`, `shimmer`, `dots`, `pulse` |
| **13 built-in empty states** | `noData`, `noInternet`, `noOrders`, `cart`, `permission`, etc. |
| **5 built-in error states** | `network`, `server`, `timeout`, `permission`, `unknown` |
| **6 transitions** | `none`, `fade`, `scale`, `slide`, `size`, `switcher` |
| **Overlay loading** | Show spinner over cached success content |
| **Pull to refresh** | Automatic `RefreshIndicator` on success |
| **Controller** | `StateController<T>` + `ControlledStateView<T>` |
| **Framework agnostic** | Works with Bloc, Riverpod, Provider, GetX, Futures, Streams |
| **Theming** | `StateViewTheme` + `ThemeExtension` integration |
| **Accessibility** | `Semantics` labels, live regions, high-contrast support |
| **Localization-ready** | `StateViewLocalizations` with English defaults |
| **Responsive** | Adaptive layouts for phone, tablet, desktop |

---

## Why smart_state_view

- **SEO keywords:** Flutter state management, async UI, loading widget, empty state widget, error state widget, skeleton loader, shimmer loader, retry UI.
- **Developer value:** fewer conditionals, consistent UX, and a stable API for long-term product screens.
- **Production fit:** tested, themeable, localized, and framework-agnostic.

---

## Screenshots

| Success | Loading (Shimmer) | Loading (Pulse) |
| :---: | :---: | :---: |
| ![Success](screenshots/success.png) | ![Shimmer](screenshots/loading-shimmer.png) | ![Pulse](screenshots/loading-pulse.png) |

| Empty (No Results) | Empty (Cart) |
| :---: | :---: |
| ![Empty list](screenshots/empty-no-results.png) | ![Empty cart](screenshots/empty-cart.png) |

| Error (Network) | Error (Server) |
| :---: | :---: |
| ![Network error](screenshots/error-network.png) | ![Server error](screenshots/error-server.png) |

---

## Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  smart_state_view: ^1.0.1
```

```bash
flutter pub get
```

Import it:

```dart
import 'package:smart_state_view/smart_state_view.dart';
```

---

## Quick Start

### Before (repetitive boilerplate)

```dart
if (isLoading) {
  return const CircularProgressIndicator();
}
if (error != null) {
  return ErrorWidget(error);
}
if (users.isEmpty) {
  return const Text('No users');
}
return UserList(users: users);
```

### After (with state_view)

```dart
StateView<List<User>>(
  state: viewState,       // ViewState.loading / success / error / empty / idle
  data: users,
  onRetry: loadUsers,
  builder: (context, users) => UserList(users: users),
)
```

That's it. **One widget. Five states. Zero boilerplate.**

---

## ViewState Enum

```dart
enum ViewState {
  idle,      // Before any action — shows nothing by default
  loading,   // Work in progress — shows loading UI
  success,   // Data loaded — shows builder(context, data)
  empty,     // No data — shows empty UI
  error,     // Operation failed — shows error UI
}
```

---

## StateView Widget — Full API

```dart
StateView<T>(
  // Required
  state: ViewState.success,

  // Data & builder
  data: myData,                                          // T?
  builder: (context, data) => MyWidget(data: data),      // success UI

  // Custom state widgets (optional — beautiful defaults provided)
  loading: StateLoading.shimmer(),                       // or any Widget
  empty: StateEmpty.noSearchResults(),                   // or any Widget
  errorBuilder: (context, error) => MyErrorWidget(error),// or use defaults
  idle: const SizedBox.shrink(),                         // shown for idle

  // Auto empty detection
  autoDetectEmpty: true,   // List/Map/Set/String.isEmpty → empty UI

  // Overlay loading
  overlayLoading: false,   // true = loading over cached success content

  // Animations
  animateTransitions: true,
  transition: StateTransition.fade,
  animationDuration: const Duration(milliseconds: 300),
  animationCurve: Curves.easeInOut,

  // Retry & refresh
  onRetry: () => loadData(),                  // shown in error widget
  onRefresh: () async => await refreshData(), // wraps success in RefreshIndicator

  // Error object
  error: myException,     // passed to errorBuilder or default error widget

  // Theme override
  theme: const StateViewTheme(spacing: 20),
)
```

---

## Auto Empty Detection

When `autoDetectEmpty: true` (default), passing `ViewState.success` with empty data **automatically** renders the empty UI:

```dart
// All of these show the empty widget — no manual ViewState.empty needed:
StateView<List<User>>(state: ViewState.success, data: []);
StateView<Map>(state: ViewState.success, data: {});
StateView<Set<int>>(state: ViewState.success, data: <int>{});
StateView<String>(state: ViewState.success, data: '');
```

Disable with `autoDetectEmpty: false` if you want full manual control.

---

## Built-in Loading Widgets

Every loader is a standalone widget — usable inside or outside `StateView`.

```dart
StateLoading.material()     // CircularProgressIndicator (centered)
StateLoading.cupertino()    // CupertinoActivityIndicator
StateLoading.adaptive()     // Material on Android, Cupertino on iOS/macOS
StateLoading.skeleton()     // Placeholder skeleton blocks
StateLoading.shimmer()      // Animated shimmer over skeleton
StateLoading.dots()         // Three bouncing dots
StateLoading.pulse()        // Pulsing circle
```

### Usage in StateView

```dart
StateView<List<Order>>(
  state: ViewState.loading,
  loading: StateLoading.shimmer(itemCount: 6, height: 80),
  builder: (context, orders) => OrderList(orders: orders),
)
```

### Standalone usage

```dart
// Use anywhere — not limited to StateView
Scaffold(
  body: isLoading ? StateLoading.dots(color: Colors.blue) : content,
)
```

---

## Built-in Empty Widgets

Each includes an icon, title, subtitle, and optional action button.

```dart
StateEmpty.noData()            // Generic no-data
StateEmpty.noInternet()        // Wi-Fi off icon
StateEmpty.noOrders()          // Receipt icon
StateEmpty.noMessages()        // Chat bubble icon
StateEmpty.noNotifications()   // Bell icon
StateEmpty.noSearchResults()   // Search icon
StateEmpty.noFavorites()       // Heart icon
StateEmpty.cart()              // Shopping cart icon
StateEmpty.payment()           // Payment icon
StateEmpty.location()          // Location icon
StateEmpty.camera()            // Camera icon
StateEmpty.gallery()           // Gallery icon
StateEmpty.permission()        // Lock icon
```

### Customizing text and actions

```dart
StateEmpty.cart(
  title: 'Nothing here yet',
  subtitle: 'Browse our catalog to add items.',
  onAction: () => Navigator.pushNamed(context, '/catalog'),
  actionLabel: 'Browse',
)
```

### Custom illustration

```dart
StateEmpty.noData(
  illustration: Image.asset('assets/empty.png', height: 200),
)
```

---

## Built-in Error Widgets

Each includes an icon, title, subtitle, and optional retry button.

```dart
StateError.network()      // Cloud-off icon
StateError.server()       // Server icon
StateError.timeout()      // Timer icon
StateError.permission()   // Block icon
StateError.unknown()      // Error icon (default)
```

### Customizing

```dart
StateError.server(
  title: 'Oops!',
  subtitle: 'Our servers are taking a break.',
  onRetry: () => fetchData(),
)
```

---

## StateController — Imperative Control

`StateController<T>` extends `ValueNotifier<StateViewSnapshot<T>>` so it works with any state management approach.

```dart
// Create
final controller = StateController<List<User>>();

// Transition states
controller.loading();                     // → ViewState.loading
controller.success(users);               // → ViewState.success + data
controller.empty();                      // → ViewState.empty
controller.error(Exception('Network'));  // → ViewState.error + error
controller.idle();                       // → ViewState.idle

// Read current state
controller.state;    // ViewState
controller.data;     // T?
controller.failure;  // Object?
controller.value;    // StateViewSnapshot<T>

// Listen
controller.addListener(() {
  print('State changed: ${controller.state}');
});

// Dispose when done
controller.dispose();
```

---

## ControlledStateView

Connects a `StateController` to the UI with zero boilerplate. Uses `ValueListenableBuilder` internally — rebuilds only when the snapshot changes.

```dart
final controller = StateController<List<Product>>();

ControlledStateView<List<Product>>(
  controller: controller,
  onRetry: () => loadProducts(),
  builder: (context, products) => ProductGrid(products: products),

  // All the same options as StateView:
  loading: StateLoading.shimmer(),
  empty: StateEmpty.cart(),
  errorBuilder: (context, error) => StateError.network(onRetry: loadProducts),
  transition: StateTransition.slide,
  overlayLoading: true,
)
```

### Loading products safely

The [complete ProductPage example](https://github.com/greelogix/flutter_state_view/blob/main/example/lib/product_page.dart) accepts a loader. Try it as the home page of a Material app.

```dart
ProductPage(fetchProducts: () async => ['Coffee', 'Tea'])
```

If the user leaves while the loader is running, the page disposes its controller. Check `mounted` before reporting either success or failure. A request counter also keeps an older response from replacing a newer refresh.

```dart
  final _controller = StateController<List<String>>();
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final request = ++_request;
    _controller.loading();
    final List<String> products;
    try {
      products = await widget.fetchProducts();
    } catch (error) {
      if (mounted && request == _request) {
        _controller.error(error);
      }
      return;
    }
    if (mounted && request == _request) {
      _controller.success(products);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
```

---

## Overlay Loading

When `overlayLoading: true`, switching to `ViewState.loading` keeps the last success content visible underneath a semi-transparent loading overlay. Ideal for pull-to-refresh or background data updates.

```dart
StateView<List<Item>>(
  state: isRefreshing ? ViewState.loading : ViewState.success,
  data: items,
  overlayLoading: true,   // ← cached list stays visible while loading
  builder: (context, items) => ItemList(items: items),
)
```

---

## Pull to Refresh

When `onRefresh` is provided, success content is automatically wrapped in a `RefreshIndicator`. Works with both scrollable and non-scrollable content.

```dart
StateView<List<User>>(
  state: ViewState.success,
  data: users,
  onRefresh: () async {
    final fresh = await userRepository.fetchAll();
    setState(() => users = fresh);
  },
  builder: (context, users) => ListView.builder(
    itemCount: users.length,
    itemBuilder: (_, i) => UserTile(user: users[i]),
  ),
)
```

---

## Animations & Transitions

Control how states switch with `StateTransition`:

```dart
enum StateTransition {
  none,       // Instant switch
  fade,       // Cross-fade (default)
  scale,      // Scale in/out
  slide,      // Slide from bottom
  size,       // Animated size change
  switcher,   // AnimatedSwitcher default (fade + scale)
}
```

### Usage

```dart
StateView<User>(
  state: viewState,
  transition: StateTransition.slide,
  animateTransitions: true,           // default: true
  animationDuration: const Duration(milliseconds: 400),
  animationCurve: Curves.easeOutCubic,
  builder: (context, user) => UserProfile(user: user),
)
```

### Disable animations

```dart
StateView<User>(
  state: viewState,
  animateTransitions: false,  // or transition: StateTransition.none
  builder: (context, user) => UserProfile(user: user),
)
```

---

## Theming

### Option 1: Per-widget theme

```dart
StateView<Order>(
  state: viewState,
  theme: const StateViewTheme(
    primaryColor: Colors.teal,
    backgroundColor: Color(0xFFF5F5F5),
    borderRadius: 16,
    spacing: 20,
    animationDuration: Duration(milliseconds: 250),
  ),
  builder: (context, order) => OrderCard(order: order),
)
```

### Option 2: App-wide via ThemeExtension

```dart
MaterialApp(
  theme: ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
    extensions: const [
      StateViewThemeExtension(
        data: StateViewTheme(
          primaryColor: Colors.indigo,
          borderRadius: 16,
          spacing: 12,
          animationDuration: Duration(milliseconds: 250),
          animationCurve: Curves.easeOutCubic,
        ),
      ),
    ],
  ),
)
```

### StateViewTheme properties

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `primaryColor` | `Color?` | theme primary | Accent for icons and buttons |
| `backgroundColor` | `Color?` | theme surface | Panel background |
| `titleStyle` | `TextStyle?` | titleLarge | Title in empty/error |
| `subtitleStyle` | `TextStyle?` | bodyMedium | Subtitle in empty/error |
| `buttonStyle` | `ButtonStyle?` | FilledButton | Action button style |
| `borderRadius` | `double` | `12` | Corner radius |
| `spacing` | `double` | `16` | Vertical spacing |
| `animationDuration` | `Duration` | `300ms` | Transition duration |
| `animationCurve` | `Curve` | `easeInOut` | Transition curve |

---

## Localization

Default English strings are provided. Override via `StateViewLocalizations`:

```dart
StateViewLocalizations(
  strings: const StateViewStrings(
    retry: 'Réessayer',
    noDataTitle: 'Aucune donnée',
    noDataSubtitle: 'Le contenu apparaîtra ici.',
    networkErrorTitle: 'Problème de connexion',
    // ... override any string
  ),
  child: MaterialApp(
    home: MyHomePage(),
  ),
)
```

---

## Framework Integration

`smart_state_view` has **zero external dependencies**. It works with any state management:

### With FutureBuilder

```dart
FutureBuilder<List<User>>(
  future: fetchUsers(),
  builder: (context, snapshot) {
    return StateView<List<User>>(
      state: snapshot.toViewState(),
      data: snapshot.data,
      error: snapshot.error,
      onRetry: () => setState(() {}),
      builder: (context, users) => UserList(users: users),
    );
  },
)
```

### With StreamBuilder

```dart
StreamBuilder<List<Message>>(
  stream: messageStream,
  builder: (context, snapshot) {
    return StateView<List<Message>>(
      state: snapshot.toViewState(),
      data: snapshot.data,
      error: snapshot.error,
      builder: (context, messages) => MessageList(messages: messages),
    );
  },
)
```

### With Bloc / Cubit

```dart
BlocBuilder<UserCubit, UserState>(
  builder: (context, state) {
    return StateView<List<User>>(
      state: state.when(
        initial: () => ViewState.idle,
        loading: () => ViewState.loading,
        loaded: (_) => ViewState.success,
        error: (_) => ViewState.error,
      ),
      data: state.users,
      error: state.errorMessage,
      onRetry: () => context.read<UserCubit>().load(),
      builder: (context, users) => UserList(users: users),
    );
  },
)
```

### With Riverpod

```dart
Consumer(
  builder: (context, ref, _) {
    final asyncUsers = ref.watch(usersProvider);
    return StateView<List<User>>(
      state: asyncUsers.when(
        data: (_) => ViewState.success,
        loading: () => ViewState.loading,
        error: (_, __) => ViewState.error,
      ),
      data: asyncUsers.valueOrNull,
      error: asyncUsers.error,
      onRetry: () => ref.invalidate(usersProvider),
      builder: (context, users) => UserList(users: users),
    );
  },
)
```

### With ValueNotifier / Provider

```dart
ValueListenableBuilder<StateViewSnapshot<List<User>>>(
  valueListenable: controller,
  builder: (context, snapshot, _) {
    return StateView<List<User>>(
      state: snapshot.state,
      data: snapshot.data,
      error: snapshot.error,
      builder: (context, users) => UserList(users: users),
    );
  },
)
```

---

## Project Layout

```text
lib/
  smart_state_view.dart            # Public barrel export
  src/
    enums/
      view_state.dart              # ViewState enum
      state_transition.dart        # StateTransition enum
    controller/
      state_controller.dart        # StateController<T>
      state_view_snapshot.dart      # StateViewSnapshot<T>
    theme/
      state_view_theme.dart        # StateViewTheme + ThemeExtension
    widgets/
      state_view.dart              # StateView<T> + ControlledStateView<T>
      state_panel.dart             # Themed background panel
      loading/
        state_loading.dart         # 7 loading widgets
      empty/
        state_empty.dart           # 13 empty states
      error/
        state_error.dart           # 5 error states
    transitions/
      state_transition_wrapper.dart
    extensions/
      async_snapshot_view_state.dart
    localization/
      state_view_strings.dart
    utils/
      empty_detection.dart
    builders/
      state_view_builders.dart
test/                              # 61 tests
example/                           # Demo app + platform projects
```

---

## Running the Example

```bash
cd example
flutter pub get
flutter run
```

The example app has four tabs:
1. **Controller** — `ControlledStateView` with `StateController`
2. **Gallery** — Switch between all 5 states + transition picker
3. **Overlay** — Overlay loading with cached data
4. **Built-ins** — Browse `StateEmpty.cart()`, `StateError.server()`, `StateLoading.pulse()`

---

## Video Walkthrough

A storyboard and recording instructions are in [`doc/video_walkthrough.md`](doc/video_walkthrough.md).

```bash
cd example && flutter run
# In another terminal:
xcrun simctl io booted recordVideo ../screenshots/state_view_demo.mp4
# Ctrl+C to stop.
```

---

## API Reference

### Exported classes and types

| Export | Description |
| --- | --- |
| `ViewState` | Enum: `idle`, `loading`, `success`, `empty`, `error` |
| `StateTransition` | Enum: `none`, `fade`, `scale`, `slide`, `size`, `switcher` |
| `StateView<T>` | Core declarative widget |
| `ControlledStateView<T>` | Widget driven by `StateController` |
| `StateController<T>` | `ValueNotifier<StateViewSnapshot<T>>` |
| `StateViewSnapshot<T>` | Immutable state + data + error |
| `StateLoading` | 7 built-in loading widgets |
| `StateEmpty` | 13 built-in empty states |
| `StateError` | 5 built-in error states |
| `StateViewTheme` | Theme data for built-in widgets |
| `StateViewThemeExtension` | `ThemeExtension` for app-wide styling |
| `StateViewStrings` | Localizable string constants |
| `StateViewLocalizations` | `InheritedWidget` for localized strings |
| `StateViewBuilder<T>` | Typedef for success builder |
| `StateViewErrorBuilder` | Typedef for error builder |
| `AsyncSnapshotViewStateX` | Extension: `asyncSnapshot.toViewState()` |
| `FutureViewStateX` | Extension: `future.watchState(...)` |

---

## Roadmap

- Pagination support
- Offline mode with cached data
- AI-generated empty state illustrations
- State inspector / DevTools integration
- Code generation for typed state classes
- Skeleton builder from widget tree
- Cached success data across state changes

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

---

## More from GreeLogix

`smart_state_view` is built and maintained by [**GreeLogix**](https://greelogix.com) — a technology solutions company specializing in Flutter, web, and mobile development. Check out our other open-source Flutter packages on [pub.dev](https://pub.dev/publishers/greelogix.com/packages):

| Package | Description |
| --- | --- |
| [**flutter_adaptive_scaler**](https://pub.dev/packages/flutter_adaptive_scaler) | Automatically scale fonts, sizes, padding, icons, and UI elements across all devices and platforms with real-time responsiveness. |
| [**best_form_validator**](https://pub.dev/packages/best_form_validator) | Comprehensive form validation for email, phone (50+ countries), password, name, age, and more with full localization. |
| [**launchify**](https://pub.dev/packages/launchify) | URL launcher UI for WhatsApp, Phone, Email, Maps, Social Apps, deep links, and custom URI schemes with customizable action buttons. |
| [**quick_popup_manager**](https://pub.dev/packages/quick_popup_manager) | Global popup system — Toasts, Snackbars, Dialogs, Bottom Sheets & Banners without BuildContext, with queuing and haptic feedback. |
| [**safe_json_mapper**](https://pub.dev/packages/safe_json_mapper) | Reflection-free JSON mapper that handles type drift, missing fields, and nested models safely using code generation. |
| [**flutter_telescope**](https://pub.dev/packages/flutter_telescope) | Network activity monitoring and debugging with beautiful UI and comprehensive logging. |
| [**secure_session_manager**](https://pub.dev/packages/secure_session_manager) | Lightweight, secure, and scalable session management for authentication, tokens, and storage. |
| [**httpio_client**](https://pub.dev/packages/httpio_client) | Unified HTTP client wrapping Dio and http with a clean, consistent API. |
| [**smart_update_manager**](https://pub.dev/packages/smart_update_manager) | Smart app update management for Flutter applications. |

> 🌐 Visit [greelogix.com](https://greelogix.com) · 📦 All packages: [pub.dev/publishers/greelogix.com](https://pub.dev/publishers/greelogix.com/packages) · 🐙 GitHub: [github.com/greelogix](https://github.com/greelogix)

---

## License

MIT — see [LICENSE](LICENSE).
