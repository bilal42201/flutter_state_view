# state_view Video Walkthrough Script

This script helps you record a 60-90 second demo that shows package integration and core functionality.

## Pre-record checklist

1. Run the example app:
   ```bash
   cd example
   flutter run
   ```
2. Use a clean simulator window size.
3. Keep system dark/light mode fixed while recording.
4. Start recording:
   ```bash
   xcrun simctl io booted recordVideo ../screenshots/state_view_walkthrough.mp4
   ```

## Storyboard (recommended)

### Scene 1 - Intro (5s)
- Show app title and tabs.
- Mention: "Single widget handles loading/success/empty/error/idle."

### Scene 2 - Integration code (15s)
- Open this snippet in editor:
  ```dart
  StateView<List<User>>(
    state: viewState,
    data: users,
    onRetry: loadUsers,
    builder: (context, users) => UserList(users: users),
  )
  ```
- Briefly show `ViewState` enum and `StateController`.

### Scene 3 - State transitions (20s)
- On Gallery tab tap:
  - Loading
  - Success
  - Empty list
  - Error
  - Idle
- Change transition dropdown (fade/slide/scale) once.

### Scene 4 - Overlay and refresh (15s)
- Open Overlay tab.
- Trigger refresh.
- Show cached content remains while loading overlay appears.

### Scene 5 - Built-ins (10s)
- Open Built-ins tab and preview:
  - `StateEmpty.cart()`
  - `StateError.server()`
  - `StateLoading.pulse()`

### Scene 6 - Outro (5s)
- Show README screenshots section quickly.
- End with: "Works with Bloc, Riverpod, Provider, Futures, and Streams."

## Post-record

1. Stop recording with `Ctrl+C`.
2. Optional compress:
   ```bash
   ffmpeg -i screenshots/state_view_walkthrough.mp4 -vcodec h264 -crf 24 screenshots/state_view_walkthrough_small.mp4
   ```
3. Add the video to GitHub release or README link.
