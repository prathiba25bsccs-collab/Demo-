# TrafficFine Tracker — Implementation Plan

> Prepared non-destructively from the existing Common Template in `Source-Code/` (`rainwater_calculator` baseline).
> No existing core template files were modified or deleted during preparation.

## 1. Goal

- **App Name:** TrafficFine Tracker
- **Statement:** An offline-first Flutter mobile application that helps vehicle owners and drivers log, organize, track due dates, manage contest/payment statuses, and review spending summaries for traffic fines across one or more vehicles.
- **Outcome:** Opening the app presents a clean Material 3 shell (light & dark theme) with bottom navigation across Overview, Fines, Vehicles, and Reports, persistent local storage via `shared_preferences`, clear status badges, overdue alerts, and release APK/AAB builds ready for verification.

## 2. Existing Template Audit Summary

| Area | Current State | Action Taken / Recommended |
|---|---|---|
| Flutter project (`Source-Code/`) | `rainwater_calculator` (`sdk: ^3.14.3`, `material_ui: ^1.14.0`, `shared_preferences: ^2.5.3`) | Kept intact; additive TrafficFine Tracker files created in empty scaffold directories |
| Core entry files | `lib/main.dart`, `lib/app.dart`, `lib/theme/app_theme.dart`, 4 placeholder screens, `test/widget_test.dart` | Untouched per constraint; switch entry point in Milestone M1 when approved |
| Empty scaffold dirs | `lib/core/`, `lib/models/`, `lib/providers/`, `lib/routes/`, `lib/services/`, `lib/utils/`, `lib/widgets/` | Populated with TrafficFine Tracker stubs and foundations |
| Android / Web branding | Package `com.example.rainwater_calculator`, label `rainwater_calculator` | Untouched per constraint; rename during M1/release prep if approved |
| Setup docs | `setup/AGENTS.md`, `setup/COMMIT_COMMAND.md`, `setup/README.md` contain unresolved merge conflict markers (`<<<<<<< HEAD` / `>>>>>>> c3486bc`) | Untouched; resolve conflicts before using `/commit` workflow |
| Git remote | `origin` points to `https://github.com/prathiba25bsccs-collab` (missing repo name) | Update `origin` to full repository URL before pushing |
| Untracked files | `setup/keylogger/Windows/logs/2026-12-31__11-41-24.log` | Untouched; add log/local ignore rules to `.gitignore` once approved |
| Tooling | `git` 2.56.1, `python` 3.14.7, `opencode` installed; `flutter`, `dart`, `adb` not found on PATH | Install/add Flutter SDK and Android SDK to PATH to run `flutter analyze`, `flutter test`, and builds |

## 3. Screens & Bottom Navigation

### Bottom Navigation Destinations (`NavigationBar` + `IndexedStack`)
1. **Overview (`overview_screen.dart`)** — Summary KPI cards (total unpaid, overdue count, paid total, vehicle count), upcoming due fines, quick "Log Fine" action.
2. **Fines (`fines_list_screen.dart`)** — Searchable, filterable list of fines (All / Unpaid / Overdue / Contested / Paid), sort by due date or amount, FAB to log a new fine.
3. **Vehicles (`vehicles_screen.dart`)** — Manage registered vehicles (plate number, label, type, fine count per vehicle).
4. **Reports (`reports_screen.dart`)** — Breakdown by offense category, status distribution, monthly spending summary, and CSV/text summary export preview.

### Secondary / Modal Screens
- **Add / Edit Fine (`add_fine_screen.dart`)** — Form for ticket number, vehicle selector, violation category, fine amount, issued date, due date, location, status, and notes with validation.
- **Fine Detail (`fine_detail_screen.dart`)** — Full ticket details, overdue indicator, status transitions (Mark Paid / Contest / Reopen), edit, and delete confirmation.

## 4. Data Model & Offline-First Persistence

All data stays on-device using `shared_preferences` (already locked at `2.5.6`) with JSON serialization via `dart:convert`. No backend or authentication required.

- **`TrafficFine` (`lib/models/traffic_fine.dart`)**
  - `id` (`String`), `ticketNumber` (`String`), `vehicleId` (`String?`)
  - `plateNumber` (`String`), `category` (`String`), `amount` (`double`)
  - `issuedDate` (`DateTime`), `dueDate` (`DateTime`), `location` (`String`)
  - `status` (`FineStatus`: `unpaid`, `paid`, `contested`), `notes` (`String`)
  - `paidDate` (`DateTime?`)
  - Computed: `isOverdue`, `effectiveStatusLabel`
- **`Vehicle` (`lib/models/vehicle.dart`)**
  - `id` (`String`), `plateNumber` (`String`), `label` (`String`), `type` (`String`), `notes` (`String`)
- **Storage Keys (`lib/core/app_constants.dart`)**
  - `traffic_fine_tracker.fines.v1`
  - `traffic_fine_tracker.vehicles.v1`
- **Service (`lib/services/storage_service.dart`)**
  - Wraps `SharedPreferences` to load/save JSON lists safely with graceful fallback on malformed data.
- **State Management (`lib/providers/fine_tracker_controller.dart`)**
  - Lightweight `ChangeNotifier` (no extra packages needed) managing loading, CRUD, filtering, and computed totals.

## 5. Theme & Folder Structure (`Source-Code/lib/`)

- **Theme (`lib/theme/traffic_fine_theme.dart`):** Material 3 light & dark themes built with `ColorScheme.fromSeed` using a deep slate-indigo seed (`#1E40AF`) and rounded `CardThemeData` (`borderRadius: 20`) matching the template's `AppTheme` convention. Semantic status colors distinguish Paid, Unpaid, Contested, and Overdue states.

```text
Source-Code/lib/
├── main.dart                          # [EXISTING CORE - UNTOUCHED]
├── app.dart                           # [EXISTING CORE - UNTOUCHED]
├── core/
│   ├── .gitkeep                       # [EXISTING]
│   └── app_constants.dart             # [NEW] App metadata, storage keys, categories
├── models/
│   ├── .gitkeep                       # [EXISTING]
│   ├── traffic_fine.dart              # [NEW] TrafficFine & FineStatus model
│   └── vehicle.dart                   # [NEW] Vehicle model
├── providers/
│   ├── .gitkeep                       # [EXISTING]
│   └── fine_tracker_controller.dart   # [NEW] ChangeNotifier state controller
├── routes/
│   ├── .gitkeep                       # [EXISTING]
│   └── app_routes.dart                # [NEW] Named route constants
├── screens/
│   ├── .gitkeep                       # [EXISTING]
│   ├── calculator_screen.dart         # [EXISTING CORE - UNTOUCHED]
│   ├── dashboard_screen.dart          # [EXISTING CORE - UNTOUCHED]
│   ├── guide_screen.dart              # [EXISTING CORE - UNTOUCHED]
│   ├── history_screen.dart            # [EXISTING CORE - UNTOUCHED]
│   ├── traffic_fine_shell.dart        # [NEW] TrafficFineTrackerApp shell (4-tab NavBar)
│   ├── overview_screen.dart           # [NEW] Overview / KPI dashboard stub
│   ├── fines_list_screen.dart         # [NEW] Searchable/filterable fines list stub
│   ├── vehicles_screen.dart           # [NEW] Vehicle management stub
│   ├── reports_screen.dart            # [NEW] Spending & category reports stub
│   ├── add_fine_screen.dart           # [NEW] Add/Edit fine form stub
│   └── fine_detail_screen.dart        # [NEW] Fine detail view stub
├── services/
│   ├── .gitkeep                       # [EXISTING]
│   └── storage_service.dart           # [NEW] SharedPreferences JSON persistence
├── theme/
│   ├── .gitkeep                       # [EXISTING]
│   ├── app_theme.dart                 # [EXISTING CORE - UNTOUCHED]
│   └── traffic_fine_theme.dart        # [NEW] Material 3 light/dark TrafficFine theme
├── utils/
│   ├── .gitkeep                       # [EXISTING]
│   └── formatters.dart                # [NEW] Date, currency, and plate formatters
└── widgets/
    ├── .gitkeep                       # [EXISTING]
    ├── empty_state_view.dart          # [NEW] Reusable empty state widget
    ├── fine_status_badge.dart         # [NEW] Semantic fine status badge
    └── summary_stat_card.dart         # [NEW] Reusable KPI summary card
```

## 6. Milestones

| Milestone | Deliverable | Screenshot | Verification |
|---|---|---|---|
| **M1 — Shell & Rewire** | Switch `main.dart` / `app.dart` (once approved) to launch `TrafficFineTrackerApp`, configure Android/web branding, resolve `setup/*.md` conflicts | `assets/screenshots/02-trafficfine-shell.png` | `flutter analyze`, `flutter test` |
| **M2 — Vehicles CRUD** | Complete Vehicles screen (add/edit/delete vehicle, validation, duplicate plate check, persistence) | `assets/screenshots/03-vehicles.png` | Unit tests for `Vehicle` & `StorageService`, `flutter analyze` |
| **M3 — Log & List Fines** | Complete Add/Edit Fine form, Fines list with search, status filter chips, and sorting | `assets/screenshots/04-fines-list.png` | Widget test for add/filter flow, `flutter analyze` |
| **M4 — Fine Details & Status Flow** | Fine detail view, Mark Paid / Contest / Reopen actions, delete confirmation, overdue calculation | `assets/screenshots/05-fine-detail.png` | Unit tests for status/overdue logic, `flutter test` |
| **M5 — Overview Dashboard** | Live KPI cards (unpaid total, overdue count, paid total, vehicles), upcoming due section, quick actions | `assets/screenshots/06-overview.png` | Widget test for summary math, `flutter analyze` |
| **M6 — Reports & Polish** | Offense category breakdown, monthly totals, light/dark contrast pass, accessibility labels, empty states | `assets/screenshots/07-reports.png` | Full `flutter analyze`, `flutter test`, release APK & AAB build |

## 7. Risks & Open Questions

1. **Core file wiring approval:** Changing `lib/main.dart`, `lib/app.dart`, `pubspec.yaml`, Android `applicationId`/label, web manifest, and `test/widget_test.dart` was intentionally deferred to honor the "no core file changes" constraint. Confirm when to perform that switchover.
2. **Flutter SDK availability:** `flutter`, `dart`, and `adb` are not currently on PATH in this environment, so static analysis, tests, screenshots, and release builds could not be executed yet.
3. **Currency & locale:** Default currency symbol is set to `₹` in `app_constants.dart` (easily configurable if another currency such as `$`, `£`, or `€` is preferred).
4. **Setup merge conflicts:** `setup/AGENTS.md`, `setup/COMMIT_COMMAND.md`, and `setup/README.md` contain unresolved merge conflict markers referencing a missing `.github/skills/commit/SKILL.md`.
5. **Git remote & `.gitignore`:** `origin` needs a full repository URL (`https://github.com/<owner>/<repo>.git`), and root `.gitignore` should ignore `setup/keylogger/Windows/logs/*.log` and `Source-Code/android/local.properties`.
6. **Legacy template files:** Decide later whether to keep or remove the untouched `rainwater_calculator` screens (`dashboard_screen.dart`, `calculator_screen.dart`, `history_screen.dart`, `guide_screen.dart`) and `app_theme.dart` after M1 cutover.
