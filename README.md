# Notice 101

A single-screen Flutter student notice board built with clean feature layering, optimistic updates with safe rollback, bilingual English/Bangla localization, and Light/Dark themes.

---

## Demo Video Walkthrough

Full end-to-end simulator recording covering: **5s skeleton loading**, **in-place card expansion**, **attachment chip**, **All / Unread / category filter chips**, **swipe-to-toggle with Undo**, **optimistic save failure rollback + Retry**, **Caught-up empty state**, **Bangla & English localization**, **Light & Dark modes**, **No notices empty state**, and **pull-to-refresh error + Retry**:

- [Watch Full Demo Video (`docs/demo/notice-101-demo.mp4`)](docs/demo/notice-101-demo.mp4)

---

## Screenshots

### Core Feed & Filters (English)

| All Notices (`All`) | Unread Filter (`Unread`) | Category Filter (`Exams`) |
| :---: | :---: | :---: |
| <img src="docs/screenshots/01-notices-all-en.png" width="240" alt="All notices feed in English" /> | <img src="docs/screenshots/02-notices-unread-filter.png" width="240" alt="Unread filter view" /> | <img src="docs/screenshots/03-notices-category-exams.png" width="240" alt="Exams category filter view" /> |

### Bangla Localization, Empty State & Controls

| Bangla Feed (`নোটিশসমূহ`) | Caught-Up Empty State & Snackbar | Demo & Mock API Controls |
| :---: | :---: | :---: |
| <img src="docs/screenshots/04-notices-all-bn.jpg" width="240" alt="Notices feed in Bangla" /> | <img src="docs/screenshots/05-notices-caught-up-bn.png" width="240" alt="All caught up state in Bangla" /> | <img src="docs/screenshots/06-demo-and-debug-controls.png" width="240" alt="Mock API and demo controls bottom sheet" /> |

---

## Project Structure

```text
├── assets/
│   ├── mock/
│   │   └── notices.json                  # 12 bilingual notices (EN/BN)
│   └── translations/
│       ├── en.json                       # English UI strings
│       └── bn.json                       # Bangla UI strings
├── docs/
│   ├── demo/
│   │   └── notice-101-demo.mp4           # Full interactive feature recording
│   └── screenshots/                      # Organized simulator screenshots
├── integration_test/
│   └── app_demo_test.dart                # Automated end-to-end feature walkthrough
├── lib/
│   ├── core/
│   │   ├── router/app_router.dart        # go_router single-screen configuration
│   │   └── theme/                        # Light/Dark ThemeData + palette/spacing tokens
│   ├── features/notices/
│   │   ├── data/                         # Dio mock adapter, remote datasource, SharedPreferences, DTOs
│   │   ├── domain/                       # Freezed entities, repository interface, debug config provider
│   │   └── presentation/                 # Riverpod controller, NoticesScreen, cards, state views
│   └── main.dart                         # App bootstrap & ProviderScope repository wiring
├── test/
│   └── notices_test.dart                 # Unit & widget tests (mock API, persistence, rollback, states)
├── AI_USAGE_LOG.md                       # Sequential log of prompts and verification steps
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
4. Verify formatting, static analysis, unit/widget tests, and end-to-end walkthrough:
   ```bash
   dart format --output=none --set-exit-if-changed lib test integration_test
   flutter analyze
   flutter test
   flutter test integration_test/app_demo_test.dart
   ```

---

## Architecture & Key Decisions

- **Feature-First Clean Layering (`lib/features/notices/{data,domain,presentation}`):**
  - `domain` holds Freezed models (`Notice`, `NoticesFeed`, `NoticeDebugConfig`), the `NoticesRepository` contract, and `noticesRepositoryProvider`.
  - `data` implements `MockNoticesAdapter` (a Dio `HttpClientAdapter`), `NoticesRemoteDataSource`, `SharedPrefsNoticesLocalStorage`, and `NoticesRepositoryImpl`.
  - `presentation` (`NoticesScreen`, `NoticesController`, and UI widgets) **never imports the `data` layer**; `main.dart` wires `noticesRepositoryProvider` via `ProviderScope.overrides`.
- **Mock API & Persistence:**
  - `MockNoticesAdapter` handles `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all` with a 5-second default fetch delay (to clearly display skeletons) and 500ms mutation delay.
  - Read flags live in the mock adapter's memory and are persisted in `SharedPreferences` (`notice_101_read_flags_v1`), surviving app restarts.
  - No random errors: tap the header tune (`🎛️`) icon (`Mock API & Demo Controls`) to switch language (`EN` / `বাংলা`), toggle Dark Mode, or arm one-shot **Fail next load once**, **Fail next save once**, **Simulate empty response**, **Fast mock delay (0.5s)**, or **Reset saved read state**.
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

---

## What Was Cut / Deferred

- None from the brief's core or bonus scope; all states, bilingual flows, screenshots, and video walkthrough are included.

---

## What I Would Do With More Time

- Add golden tests across Light/Dark themes and English/Bangla locales.
- Support search/keyword filtering and grouped date headers (`Today`, `Yesterday`) for larger notice feeds.
- Add retry exponential backoff and an offline write queue if backed by a real REST API.

---

## AI Usage Log

See [AI_USAGE_LOG.md](AI_USAGE_LOG.md) for the prompt-by-prompt log.
