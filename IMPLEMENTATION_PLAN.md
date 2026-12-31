# Implementation Plan — Research Radar

## Goal
Build **Research Radar**, an offline-first Flutter mobile application for students and academic researchers to discover papers in chosen topics, organize citations and reading lists, annotate PDFs, track reading progress, manage conference/journal deadlines, and export their research data in open formats.

**Outcome:** A functional, polished student prototype built inside `Source-Code/` with Material 3 (light & dark themes), bottom navigation, local persistence, pre-seeded sample academic data, passing `flutter analyze` and `flutter test`, and release Android build artifacts.

---

## Core Screens & Bottom Navigation

| Tab | Screen | Purpose |
|---|---|---|
| 1 | **Discover** (`discover_screen.dart`) | Paper discovery feed filtered by followed topics, recency, and review status (`Peer-Reviewed` / `Preprint`), plus search and manual add. |
| 2 | **Library** (`library_screen.dart`) | Citation storage with collections, tags, read status, BibTeX/RIS preview, and quick-add to reading lists. |
| 3 | **Reader** (`reader_screen.dart`) | Reading progress queue + PDF annotation workspace (highlights, page notes, bookmarks, key takeaways). |
| 4 | **Deadlines** (`deadlines_screen.dart`) | Conference & journal deadline tracker with countdowns, timezone labels (`AoE`), submission status, and local reminders. |

*Secondary screens / modals:* **Topics Manager** (follow/unfollow keywords), **Paper Detail & Citation Sheet**, and **Export / Backup Sheet** (BibTeX, Markdown notes, JSON).

---

## Data Model & Offline-First Persistence

- **State Management:** `ChangeNotifier` / `Provider` (or lightweight `ValueNotifier` controllers) for predictable state updates without heavy boilerplate.
- **Local Persistence:** `shared_preferences` + JSON serialization (with optional migration to `sqflite` later) storing:
  - `ResearchPaper` (id, title, authors, year, venue, topic, sourceType, doiOrArxiv, abstract, readingStatus, readingProgress)
  - `TopicFilter` (id, name, isFollowed)
  - `PdfAnnotation` (id, paperId, pageNumber, type: highlight/note/bookmark, excerpt, comment, createdAt)
  - `ReadingList` (id, name, paperIds, priority)
  - `VenueDeadline` (id, venueName, track, deadlineDate, timezone, status, sourceLabel, reminderEnabled)
- **Seed Data:** Pre-loaded sample papers, topics, annotations, and venue deadlines so the prototype is immediately usable offline with no login.
- **Privacy & Ownership:** All data stays on-device. Original PDFs remain unmodified; annotations are stored separately as sidecar JSON records.

---

## Theme & `Source-Code/lib/` Structure

- **Theme:** Material 3 (`useMaterial3: true`), light & dark `ThemeData` in `lib/theme/app_theme.dart` with clear academic typography and accessible contrast.
- **Folder layout (preserving official Common-Template structure):**

```text
Source-Code/lib/
├── main.dart
├── app.dart
├── theme/
│   └── app_theme.dart
├── models/
│   ├── research_paper.dart
│   ├── pdf_annotation.dart
│   ├── reading_list.dart
│   └── venue_deadline.dart
├── services/
│   ├── local_storage_service.dart
│   ├── seed_data_service.dart
│   ├── export_service.dart
│   └── reminder_service.dart
├── providers/
│   └── radar_provider.dart
├── screens/
│   ├── discover_screen.dart
│   ├── library_screen.dart
│   ├── reader_screen.dart
│   └── deadlines_screen.dart
├── widgets/
│   ├── paper_card.dart
│   ├── topic_chip_bar.dart
│   ├── annotation_sheet.dart
│   └── deadline_card.dart
└── utils/
    └── formatters.dart
```

---

## Milestones & Acceptance Criteria

| Milestone | Scope | Acceptance Criteria | Screenshot |
|---|---|---|---|
| **M1 — App Shell & Theme** | Rename template metadata to `research_radar`, Material 3 light/dark theme, 4-tab bottom navigation shell, `RadarProvider` with seed data. | - App launches with no errors on Chrome/Android.<br>- Light & dark themes render cleanly.<br>- All 4 tabs switch smoothly.<br>- `flutter analyze` (0 errors) & `flutter test` pass. | `01-app-shell.png` |
| **M2 — Paper Discovery & Topic Following** | Discover feed with search, topic chips, follow/unfollow Topics Manager, provenance badges (`Peer-Reviewed` / `Preprint`), and manual paper entry. | - Users can follow/unfollow topics and see the feed filter immediately.<br>- Search matches title, author, or venue.<br>- Adding a paper persists across app restarts. | `02-discover-topics.png` |
| **M3 — Citation Storage & Library** | Library screen with collections/tags, status filter (`To Read`, `Reading`, `Cited`), BibTeX/RIS citation preview, and copy-to-clipboard. | - Papers saved from Discover appear in Library.<br>- Users can change status/tags and view valid BibTeX output.<br>- Changes persist locally. | `03-library-citations.png` |
| **M4 — PDF Annotation Workspace** | Reader screen with local PDF/document placeholder viewer, add/edit/delete highlights, page bookmarks, and inline notes linked to page numbers. | - Users can attach a note/highlight/bookmark to a paper + page number.<br>- Annotations persist as sidecar records without modifying source PDFs.<br>- Notes list updates immediately. | `04-pdf-annotations.png` |
| **M5 — Reading Progress & Deadlines** | Reading queue progress sliders/percentage, Deadlines tab with `AoE` countdowns, submission status, `Official` vs `User-Entered` badge, and local reminder toggle. | - Users can update reading progress (0–100%) and reorder/filter reading lists.<br>- Deadlines show accurate countdowns and timezone.<br>- Reminder toggle persists. | `05-progress-deadlines.png` |
| **M6 — Export, Polish & Release Prep** | Export sheet generating BibTeX (`.bib`), Markdown notes (`.md`), and JSON backup; empty states, error handling, and final test coverage. | - Export preview generates valid BibTeX, Markdown, and JSON.<br>- One-tap copy/share works without crashing.<br>- `flutter analyze` (0 errors) & `flutter test` pass. | `06-export-polish.png` |

---

## Verification at Each Milestone
1. Run `flutter analyze` inside `Source-Code/` → **0 errors**.
2. Run `flutter test` inside `Source-Code/` → **all tests pass**.
3. Run `flutter run -d chrome --web-port=8080` and capture `assets/screenshots/NN-short-name.png`.
4. Commit via `/commit-progression-changelog-builder` (2 commits: primary + `docs(changelog)`).

---

## Risks & Open Questions
- **PDF Rendering on Web vs. Android:** Heavy native PDF plugins can behave differently across Android and Chrome; for the student prototype, keep the annotation data layer plugin-agnostic and support lightweight local preview/selection first.
- **Local Notifications on Chrome:** `flutter_local_notifications` targets Android/iOS; Chrome will show in-app reminder badges/status while Android enables scheduled reminders.
- **Live Paper APIs (Optional):** Prototype uses pre-seeded offline data first so it works reliably without API keys or network failures; arXiv/Crossref live fetch can be added after M6 if needed.
