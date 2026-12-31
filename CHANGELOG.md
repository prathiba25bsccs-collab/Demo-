# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [ffddd1c] - 2026-12-31 14:39:00 IST

- **Progression**: `d2678f9` --> `74351fe` --> `ffddd1c`
- **Old Commit Hash**: `d2678f9`
- **New Commit Hash**: `ffddd1c`
- **Timestamp (IST)**: `2026-12-31 14:39:00 IST`
- **Commit Message**: `style(dashboard): refine colors, typography, cards, and mobile spacing`

### Progression Summary
Upgraded `TrafficFineTheme` with a cohesive slate/midnight-navy light and dark palette, explicit `TextTheme` hierarchy with `FontFeature.tabularFigures()`, brightness-aware semantic color helpers, subtle card shadows, and styled buttons, chips, dividers, and navigation bar themes.
Polished `SummaryStatCard` with gradient top accent bars, hairline borders, percentage gauges, and compact vertical amount stacking to prevent truncation or overflow on narrow mobile screens.
Refined `FineStatusBadge` with brightness-aware colors, hairline borders, and status indicator dots for Paid, Unpaid, Contested, and Overdue states.
Enhanced `OverviewScreen` with a settlement ring gauge on tablet/desktop, slim inline progress bar on compact phones, IND-style license plate badges, semantic offense category icon tints, and balanced responsive spacing; original template core files remained untouched.

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`: `2026-12-31__11-41-24.log` (1054 bytes), `2026-12-31__12-01-45.log` (1039 bytes), `2026-12-31__13-01-40.log` (452 bytes), `2026-12-31__14-24-25.log` (0 bytes), and `log.txt` (16 bytes).
Per repository privacy guidelines, keylogger log contents were not read and raw log files were not staged or committed.

---

## [d2678f9] - 2026-12-31 13:18:30 IST

- **Progression**: `ba5637b` --> `0764d2e` --> `d2678f9`
- **Old Commit Hash**: `ba5637b`
- **New Commit Hash**: `d2678f9`
- **Timestamp (IST)**: `2026-12-31 13:18:30 IST`
- **Commit Message**: `feat(nav): wire Dashboard, Vehicles, Challans, History, and Notifications`

### Progression Summary
Added route constants for Dashboard, Challans, History, and Notifications in `Source-Code/lib/routes/app_routes.dart` and updated `appDestinations` in `app_navigation.dart` to expose all 5 requested navigation links.
Connected each destination in `TrafficFineTrackerApp` (`IndexedStack` indices 0–4) with responsive `VehiclesScreen` fleet cards and interactive status filter chips in `FinesListScreen`.
Created `ChallanHistoryScreen` for settled payment records and `NotificationsScreen` for overdue, due-date, dispute, and payment alerts with read-state controls.
Expanded `Source-Code/test/responsive_layout_test.dart` to verify all 5 links and page switches across compact, medium, and expanded breakpoints; original template core files remained untouched.

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`: `2026-12-31__11-41-24.log` (1054 bytes), `2026-12-31__12-01-45.log` (1039 bytes), `2026-12-31__13-01-40.log` (0 bytes), and `log.txt` (16 bytes).
Per repository privacy guidelines, keylogger log contents were not read and raw log files were not staged or committed.

---

## [ba5637b] - 2026-12-31 13:03:00 IST

- **Progression**: `0399b2f` --> `12f32d9` --> `bd02ccf` --> `ba5637b`
- **Old Commit Hash**: `bd02ccf`
- **New Commit Hash**: `ba5637b`
- **Timestamp (IST)**: `2026-12-31 13:03:00 IST`
- **Commit Message**: `feat(dashboard): add automobile-themed challan summary dashboard`

### Progression Summary
Added deterministic sample fleet and challan records in `Source-Code/lib/data/sample_challans.dart` (3 vehicles, 8 challans: 4 pending including 2 overdue and 1 contested, 4 paid).
Extended `TrafficFineTheme` with automobile cockpit gradient and road-signal accent colors, and enhanced `SummaryStatCard` with top accent strip, badge pill, amount readout, and gauge progress bar.
Built the automobile-themed `OverviewScreen` dashboard with hero banner, responsive Total/Pending/Paid summary cards, My Fleet snapshot with license-plate badges, and Recent Challans list.
Added `Source-Code/test/dashboard_test.dart` to verify computed KPI counts/amounts and fleet plates; original template core files remained untouched.

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`: `2026-12-31__11-41-24.log` (1054 bytes), `2026-12-31__12-01-45.log` (1039 bytes), `2026-12-31__13-01-40.log` (0 bytes), and `log.txt` (16 bytes).
Per repository privacy guidelines, keylogger log contents were not read and raw log files were not staged or committed.

---

## [0399b2f] - 2026-12-31 12:41:00 IST

- **Progression**: `f2b664d` --> `0399b2f`
- **Old Commit Hash**: `f2b664d`
- **New Commit Hash**: `0399b2f`
- **Timestamp (IST)**: `2026-12-31 12:41:00 IST`
- **Commit Message**: `feat(layout): add responsive header, navigation, and footer shell`

### Progression Summary
Added responsive breakpoints (`LayoutBreakpoints` and `ScreenSizeClass`) and shared navigation metadata for TrafficFine Tracker.
Created reusable Material 3 `AppHeader`, `AppFooter`, `AppBottomNavigation`, `AppSideNavigation`, and `ResponsiveAppShell` widgets matching the existing `material_ui` styling.
Wired the responsive shell into `TrafficFineTrackerApp`, updated the overview hero and KPI grid to adapt across mobile, tablet, and desktop widths, and removed duplicate nested scaffolds from placeholder screens.
Added widget tests in `Source-Code/test/responsive_layout_test.dart` covering compact, medium, and expanded breakpoints; original template core files remained untouched.

### Keylogger Report
Log files exist in `setup/keylogger/Windows/logs/`: `2026-12-31__11-41-24.log` (1054 bytes), `2026-12-31__12-01-45.log` (0 bytes), and `log.txt` (16 bytes).
Per repository privacy guidelines, keylogger log contents were not read and raw log files were not staged or committed.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
