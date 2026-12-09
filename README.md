# Notice 101

A single-screen Flutter student notice board built with clean feature layering, optimistic updates with safe rollback, bilingual English/Bangla localization, and Light/Dark themes.

---

## Demo Recording (30s)

- [Watch / Download `demo.mp4` (30s, 1.4 MB)](demo.mp4)

---

## Screenshots

### Core Feed & Filters (English)

| All Notices | Unread Filter | Exams Filter |
| :---: | :---: | :---: |
| <img src="screenshots/01-notices-all-en.png" width="220" height="477" alt="All notices feed in English" /> | <img src="screenshots/02-notices-unread-filter.png" width="220" height="477" alt="Unread filter view" /> | <img src="screenshots/03-notices-category-exams.png" width="220" height="477" alt="Exams category filter view" /> |

### Bangla Localization, Empty State & Controls

| Bangla Feed | Caught-Up State | Demo Controls |
| :---: | :---: | :---: |
| <img src="screenshots/04-notices-all-bn.jpg" width="220" height="477" alt="Notices feed in Bangla" /> | <img src="screenshots/05-notices-caught-up-bn.png" width="220" height="477" alt="All caught up state in Bangla" /> | <img src="screenshots/06-demo-and-debug-controls.png" width="220" height="477" alt="Mock API and demo controls bottom sheet" /> |

---

## Project Structure

```text
├── assets/
│   ├── mock/notices.json                 # 12 bilingual notices (EN/BN)
│   └── translations/{en,bn}.json         # English & Bangla UI copy
├── lib/
│   ├── core/
│   │   ├── router/app_router.dart        # go_router single-screen setup
│   │   └── theme/                        # Light/Dark themes + palette & spacing tokens
│   ├── features/notices/
│   │   ├── data/                         # Dio mock adapter, SharedPreferences, DTOs, repo impl
│   │   ├── domain/                       # Freezed models, repository interface, debug config
│   │   └── presentation/                 # Riverpod controller, NoticesScreen, cards, state views
│   └── main.dart                         # App entry & ProviderScope overrides
├── screenshots/                          # Phone screenshots across states & locales
├── test/notices_test.dart                # Unit & widget tests
├── demo.mp4                              # 30-second feature walkthrough recording
├── AI_USAGE_LOG.md                       # Sequential log of prompts used
└── README.md
```

---

## How to Run

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Generate Riverpod and Freezed code (already generated in repo; re-run if models/providers change):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Run the app:
   ```bash
   flutter run
   ```
4. Verify formatting, static analysis, and tests:
   ```bash
   dart format --output=none --set-exit-if-changed lib test
   flutter analyze
   flutter test
   ```

---

## Architecture & Key Decisions

- **Feature-First Clean Layering (`lib/features/notices/{data,domain,presentation}`):**
  - `domain` holds Freezed models (`Notice`, `NoticesFeed`), `NoticeDebugConfig`, the `NoticesRepository` contract, and `noticesRepositoryProvider`.
  - `data` implements `MockNoticesAdapter` (a Dio `HttpClientAdapter`), `SharedPrefsNoticesLocalStorage`, and `NoticesRepositoryImpl`.
  - `presentation` (`NoticesScreen`, `NoticesController`, and UI widgets) never imports `data`; `main.dart` wires `noticesRepositoryProvider` via `ProviderScope.overrides`.
- **Mock API & Persistence:**
  - `MockNoticesAdapter` handles `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all` with a 5s default fetch delay and 500ms mutation delay.
  - Read flags stay in mock API memory and persist via `SharedPreferences` across app restarts.
  - No random errors: use the header tune (`🎛️`) icon (`Mock API & Demo Controls`) to toggle language, Dark Mode, one-shot load/save failures, empty state simulation, fast delay, or read-state reset.
- **Optimistic UI & Accessibility:**
  - Unread notices stand out via typography weight, unread indicator dot, `"New"` label, and tinted icon background; read notices fade back.
  - Tapping a notice expands it in place, marks it read optimistically, and decrements the unread badge immediately.
  - Concurrent/double taps are guarded; failed saves roll back cleanly and offer a `"RETRY"` snackbar.
- **Included Bonus Features:**
  - Category filter chips (`Exams`, `Classes`, `General`), swipe left/right to toggle read/unread with `UNDO`, and attachment chips on linked notices.

---

## What Was Cut / Deferred

- Nothing from the core or bonus scope; all required screens, states, bilingual copy, screenshots, and the 30-second demo video are included.

---

## What I Would Do With More Time

- Add golden tests across Light/Dark themes and English/Bangla locales.
- Add keyword search and date grouping (`Today`, `Yesterday`) for larger notice feeds.

---

## AI Usage Log

See [AI_USAGE_LOG.md](AI_USAGE_LOG.md) for the prompt-by-prompt log.
