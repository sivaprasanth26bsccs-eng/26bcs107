# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [096a0ba] - 2026-12-31 15:28:15 IST

- **Progression**: `afb2b99` --> `a0816df` --> `096a0ba`
- **Old Commit Hash**: `afb2b99`
- **New Commit Hash**: `096a0ba`
- **Timestamp (IST)**: `2026-12-31 15:28:15 IST`
- **Commit Message**: `discovery interface`

### Progression Summary
Added the dedicated paper search and topic-following interface in `Source-Code/lib/screens/discovery_screen.dart`.
Implemented keyword search with clear button, interactive topic chips, a `TopicFollowingScreen`, provenance/followed-only filters, and sorting (`Newest`, `Oldest`, `Title A–Z`).
Displayed title, authors, abstract preview, year, venue, and source badges without implying unavailable metadata.
Wired the new discovery screen into `Source-Code/lib/app.dart`.

### Keylogger Report
One log file was staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__15-02-53.log` (16 insertions).
The contents of the keylogger log file were not read or exposed in this changelog entry.
Only the presence and line count of the staged log file are recorded alongside the discovery interface commit.

---

## [afb2b99] - 2026-12-31 15:09:15 IST

- **Progression**: `86d395a` --> `11dec01` --> `afb2b99`
- **Old Commit Hash**: `86d395a`
- **New Commit Hash**: `afb2b99`
- **Timestamp (IST)**: `2026-12-31 15:09:15 IST`
- **Commit Message**: `navigation`

### Progression Summary
Implemented accessible navigation in `Source-Code/lib/app.dart` connecting Dashboard, Discovery, Library, Deadlines, Reading Lists, PDF Reader, Citations, and Settings.
Added `Source-Code/lib/screens/section_screens.dart` with `IndexedStack` preservation and `SecondaryPage` providing explicit back navigation.
Preserved discovery search queries, reading list drafts, and PDF annotation drafts across navigation using shared `TextEditingController`s.
Updated `Source-Code/lib/main.dart` to launch `ResearchRadarApp`.

### Keylogger Report
Two log files were staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__14-08-54.log` (2065 -> 2652 bytes) and new `2026-12-31__15-02-53.log` (1 insertion).
The contents of the keylogger log files were not read or exposed in this changelog entry.
Only the presence and size changes of the staged log files are recorded alongside the navigation commit.

---

## [86d395a] - 2026-12-31 14:56:15 IST

- **Progression**: `270d1ff` --> `5225c22` --> `86d395a`
- **Old Commit Hash**: `270d1ff`
- **New Commit Hash**: `86d395a`
- **Timestamp (IST)**: `2026-12-31 14:56:15 IST`
- **Commit Message**: `research dashboard`

### Progression Summary
Implemented the Research Radar dashboard in `Source-Code/lib/screens/dashboard_screen.dart` connected to `RadarState`.
Displayed followed topics, recently discovered papers, saved references, reading progress indicators, and upcoming venue deadlines.
Added clear status badges distinguishing `NEW`, `SAVED`, `READ`, and `OVERDUE` items along with accessible `Semantics` labels.
Included dedicated loading and empty state cards across all dashboard sections.

### Keylogger Report
One log file was staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__14-08-54.log` (2043 -> 2065 bytes).
The contents of the keylogger log file were not read or exposed in this changelog entry.
Only the presence and byte-size change of the staged log file are recorded alongside the research dashboard commit.

---

## [270d1ff] - 2026-12-31 14:50:15 IST

- **Progression**: `9c06e75` --> `1a6961d` --> `270d1ff`
- **Old Commit Hash**: `9c06e75`
- **New Commit Hash**: `270d1ff`
- **Timestamp (IST)**: `2026-12-31 14:50:15 IST`
- **Commit Message**: `design system`

### Progression Summary
Added the Material 3 light and dark design system in `Source-Code/lib/theme/app_theme.dart` with accessible contrast, typography hierarchy, and 48dp minimum touch targets.
Added `ResponsiveNavScaffold` in `Source-Code/lib/widgets/responsive_nav_scaffold.dart` with `NavigationBar` for phones, `NavigationRail` for tablets, and `Semantics` labels.
Committed the Research Radar domain models (`models/`), interchangeable academic adapters (`repositories/`), services (`services/`), and centralized state (`state/radar_state.dart`).
Total staged change: 20 files changed, 1121 insertions, 21 deletions.

### Keylogger Report
One log file was staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__14-08-54.log` (1149 -> 2043 bytes).
The contents of the keylogger log file were not read or exposed in this changelog entry.
Only the presence and byte-size change of the staged log file are recorded alongside the design system commit.

---

## [9c06e75] - 2026-12-31 14:38:00 IST

- **Progression**: `c4ebd8e` --> `886eb73` --> `9c06e75`
- **Old Commit Hash**: `c4ebd8e`
- **New Commit Hash**: `9c06e75`
- **Timestamp (IST)**: `2026-12-31 14:38:00 IST`
- **Commit Message**: `project architecture`

### Progression Summary
Scaffolded the separated Research Radar architecture under `Source-Code/lib/` (`models/`, `repositories/`, `services/`, and `state/`).
Defined domain models for papers, authors, topics, citations, reading lists, PDF annotations, venue deadlines, reminders, and `AsyncState<T>`.
Implemented interchangeable `LocalSampleAcademicAdapter` and `LiveAcademicAdapter` behind `AcademicDataSource` and `ResearchRepository`.
Only the already-staged keylogger log update was committed; the new Dart files remain untracked until staged by the user.

### Keylogger Report
One log file was staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__14-08-54.log` (1 insertion).
The contents of the keylogger log file were not read or exposed in this changelog entry.
Only the presence and line count of the staged log file are recorded alongside the project architecture commit.

---

## [c4ebd8e] - 2026-12-31 14:26:15 IST

- **Progression**: `fc1b6dd` --> `643b6f7` --> `c4ebd8e`
- **Old Commit Hash**: `fc1b6dd`
- **New Commit Hash**: `c4ebd8e`
- **Timestamp (IST)**: `2026-12-31 14:26:15 IST`
- **Commit Message**: `Environment verification`

### Progression Summary
Verified the local toolchain: Git (`2.56.1.windows.2`), Java 9 (JDK 17/21 needed for Gradle `9.5.0`), and agent wiring (`opencode.json`, `SKILL.md`, `AGENTS.md`, `COMMIT_COMMAND.md`).
Identified missing `PATH` tools (`flutter`, `dart`, `adb`/Android SDK), unavailable `python.exe`, and blocked `opencode.ps1` execution policy.
Evaluated compatible Research Radar dependencies (`shared_preferences`, sidecar JSON annotations, pure-Dart BibTeX/MD/JSON export, and optional arXiv/Crossref APIs).
Committed the staged Windows keylogger session log update under `setup/keylogger/Windows/logs/`.

### Keylogger Report
One log file was staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__14-08-54.log` (5 insertions).
The contents of the keylogger log file were not read or exposed in this changelog entry.
Only the presence and line count of the staged log file are recorded alongside the Environment verification commit.

---

## [fc1b6dd] - 2026-12-31 14:13:30 IST

- **Progression**: `dc856a4` --> `e7cce93` --> `fc1b6dd`
- **Old Commit Hash**: `dc856a4`
- **New Commit Hash**: `fc1b6dd`
- **Timestamp (IST)**: `2026-12-31 14:13:30 IST`
- **Commit Message**: `Implementation plan.`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` at the repository root defining the Research Radar Flutter and Dart architecture.
Documented 4 bottom navigation screens, offline-first data models, Material 3 light/dark theme, and the `Source-Code/lib/` folder layout.
Outlined six milestones (M1–M6) with clear acceptance criteria covering paper discovery, topic following, citations, PDF annotations, reading progress, deadlines, and export.
Preserved the official Common-Template structure without modifying application source code yet.

### Keylogger Report
Two log files were staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__13-00-56.log` (773 bytes) and new `2026-12-31__14-08-54.log`.
The contents of the keylogger log files were not read or exposed in this changelog entry.
Only the presence and size changes of the log files are recorded alongside the Implementation plan commit.

---

## [dc856a4] - 2026-12-31 13:08:30 IST

- **Progression**: `2eef2ac` --> `25372a4` --> `dc856a4`
- **Old Commit Hash**: `2eef2ac`
- **New Commit Hash**: `dc856a4`
- **Timestamp (IST)**: `2026-12-31 13:08:30 IST`
- **Commit Message**: `Problem statement`

### Progression Summary
Defined the Research Radar problem statement covering paper discovery, reference organization, PDF annotation, reading lists, and conference/journal deadlines.
Documented user roles, privacy requirements, source reliability standards, and data ownership rules for the offline-first Flutter app.
Committed the staged Windows keylogger session logs under `setup/keylogger/Windows/logs/` for this checkpoint.
No application source files in `Source-Code/` were modified in this step.

### Keylogger Report
Two log files were staged in `setup/keylogger/Windows/logs/`: updated `2026-12-31__12-31-16.log` (32 insertions, 1 deletion) and new `2026-12-31__13-00-56.log`.
The contents of the keylogger log files were not read or exposed in this changelog entry.
Only the presence and diff line counts of the log files are recorded alongside the Problem statement commit.

---

## [2eef2ac] - 2026-12-31 12:46:00 IST

- **Progression**: `35a1ba4` --> `2eef2ac`
- **Old Commit Hash**: `35a1ba4`
- **New Commit Hash**: `2eef2ac`
- **Timestamp (IST)**: `2026-12-31 12:46:00 IST`
- **Commit Message**: `repository analyssi`

### Progression Summary
Added two Windows keylogger session log files recorded during the initial repository analysis checkpoint.
Both files (`2026-12-31__12-27-57.log` and `2026-12-31__12-31-16.log`) were staged and committed under `setup/keylogger/Windows/logs/`.
No application source files in `Source-Code/` were modified in this checkpoint.
The official Common-Template project structure was preserved for the upcoming Research Radar implementation.

### Keylogger Report
Two new log files exist in `setup/keylogger/Windows/logs/` for this session (`2026-12-31__12-27-57.log` with 3 lines and `2026-12-31__12-31-16.log` with 9 lines).
The contents of the keylogger log files were not read or exposed in this changelog entry.
Only the presence and staged line counts of the log files are recorded alongside the repository analysis commit.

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
