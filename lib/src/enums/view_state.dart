/// Represents the current phase of asynchronous or data-driven UI.
enum ViewState {
  /// Initial state before any work has started; shows [idle] content by default.
  idle,

  /// Work in progress; shows loading UI.
  loading,

  /// Data loaded successfully; shows [builder] with [data].
  success,

  /// No data to display; shows empty UI.
  empty,

  /// Operation failed; shows error UI.
  error,
}
