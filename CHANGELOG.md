# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0]

- Use standalone Material and Cupertino packages. Requires Flutter 3.44 or later and Dart 3.12 or later.
- Show how to handle overlapping refreshes and navigation in the product page example.

## [1.0.1]

- Forward the original exception from a failed future to watchState listeners.
- Fix the example and test imports after the package rename.
- Shorten the package summary for pub.dev.

## [1.0.0] - 2026-07-29

### Changed

- Renamed package from `state_view` to `smart_state_view`
- First stable release under GreeLogix publisher
- Added GreeLogix branding, package links, and SEO-optimized metadata

## [0.2.0] - 2026-07-29

### Added

- `StateViewSnapshot<T>` and `ValueNotifier`-backed `StateController`
- `StatePanel` themed backgrounds and accessibility text scaling
- `AsyncSnapshot` / `Future` extensions for framework-agnostic wiring
- Expanded tests (transitions, refresh, extensions, overlay cache)
- Example app tabs: controller, gallery, overlay, built-ins

### Changed

- Platform projects moved under `example/`
- Overlay loading retains last success UI without requiring concurrent data
- `ControlledStateView` uses `ValueListenableBuilder`

## [0.1.0] - 2026-07-29

### Added

- `StateView<T>` and `ControlledStateView<T>` widgets
- `ViewState` and `StateTransition` enums
- `StateController<T>` for imperative state updates
- Built-in loading, empty, and error widgets
- `StateViewTheme` and `ThemeExtension` integration
- Auto empty detection for collections and strings
- Overlay loading and pull-to-refresh support
- English localization via `StateViewLocalizations`
- Example application and test suite
