# Notice 101

A single-screen Flutter student notice board built with clean feature layering, optimistic updates with safe rollback, bilingual English/Bangla localization, and Light/Dark themes.

## How to Run

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Generate Riverpod and Freezed code (already generated in repo, re-run if models/providers change):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app:
   ```bash
   flutter run
   ```
4. Verify static analysis & tests:
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze
   flutter test
   ```

## Architecture & Key Decisions

- **Feature-First Clean Layering (`lib/features/notices/{data,domain,presentation}`):**
  - `domain` holds Freezed models (`Notice`, `NoticesFeed`, `NoticeDebugConfig`), `NoticesRepository` contract, and `noticesRepositoryProvider`.
  - `data` implements `MockNoticesAdapter` (a Dio `HttpClientAdapter`), `NoticesRemoteDataSource`, `SharedPrefsNoticesLocalStorage`, and `NoticesRepositoryImpl`.
  - `presentation` (`NoticesScreen`, `NoticesController`, and UI widgets) **never imports the `data` layer**; `main.dart` wires `noticesRepositoryProvider` via `ProviderScope.overrides`.
- **Mock API & Persistence:**
  - `MockNoticesAdapter` handles `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all` with a 5-second default fetch delay (to clearly display skeletons) and 500ms mutation delay.
  - Read flags live in the mock adapter's memory and are persisted in `SharedPreferences` (`notice_101_read_flags_v1`), surviving app restarts.
  - No random errors: use the header tune icon (`Mock API & Demo Controls`) to toggle one-shot **Fail next load once**, **Fail next save once**, **Simulate empty response**, **Fast mock delay (0.5s)**, or **Reset saved read state**.
- **Optimistic UI & Accessibility:**
  - Unread notices stand out without color alone (bold typography, unread dot, `"New"` label, and tinted icon container); read notices fade back.
  - Tapping a notice expands it in place (no separate detail screen), optimistically marks it read, and decrements the unread badge immediately.
  - Double taps and concurrent mutations are guarded by `inFlightNoticeIds` / `isMarkingAllRead`.
  - Failed saves roll back to the prior state and show a dark snackbar (`"Couldn't mark as read"`) with a `"RETRY"` action.
- **Localization & Theme:**
  - English (`en`) and Bangla (`bn`) powered by `easy_localization` (`assets/translations/{en,bn}.json`) with zero hard-coded user text.
  - Light and Dark themes built from the brief's palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`) using custom `ThemeExtension`s for colors and spacing.
- **Included Bonus Features:**
  - Category filter chips (`Exams`, `Classes`, `General`) alongside `All` and `Unread`.
  - Swipe left/right on any card to toggle read/unread with an `UNDO` snackbar.
  - Tappable attachment chip on notices that include a link.

## What Was Cut / Deferred

- **Live device screenshots & 30-second screen recording:** Must be captured manually on a physical/emulator phone using the built-in debug switch to demonstrate Loading, Empty, Error, Rollback, Light/Dark, and EN/BN states.

## What I Would Do With More Time

- Add golden tests across Light/Dark themes and English/Bangla locales.
- Support search/keyword filtering and grouped date headers (`Today`, `Yesterday`) for larger notice feeds.
- Add retry exponential backoff and offline write queue if backed by a real REST API.

## AI Usage Log

See [AI_USAGE_LOG.md](AI_USAGE_LOG.md) for the prompt-by-prompt log.
