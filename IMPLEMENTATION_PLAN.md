# APPLYA — Implementation Plan

> **App name:** APPLYA  
> **Working folder:** `Source-Code/` (Flutter project lives and runs from here)  
> **Platform targets:** Android (primary), Web/Chrome (preview & screenshots)  
> **Git branch:** `main` (`https://github.com/deepana25bscit-max/applya.git`)  
> **Security policy:** All keylogger/keyboard-monitoring tasks are skipped. Changelog progression commits will use `--no-keylog`.

---

## 1. Goal

**Statement:** APPLYA is a Government Services Application Organizer that helps citizens discover government services, understand application requirements, maintain records, organize required documents, and track application status.

**Outcome:** A fully functional, offline-first Android application with a clean, professional Material 3 interface (light and dark mode) and reliable local application management.

---

## 2. Screens & Bottom Navigation

### Bottom Navigation (4 tabs)

| Index | Label | Icon | Screen |
|---|---|---|---|
| 0 | Home | `Icons.home_outlined` / `Icons.home` | `HomeScreen` |
| 1 | Services | `Icons.explore_outlined` / `Icons.explore` | `ServicesScreen` |
| 2 | Applications | `Icons.assignment_outlined` / `Icons.assignment` | `ApplicationsScreen` |
| 3 | Documents | `Icons.folder_outlined` / `Icons.folder` | `DocumentsScreen` |

### All Screens (one line each)

- **HomeScreen (Dashboard):** Shows live application counts, upcoming deadlines, missing-document alerts, quick actions, and recently updated applications.
- **ServicesScreen (Discover):** Lets citizens search and filter a built-in catalog of government services by category.
- **ServiceDetailScreen:** Displays service overview, eligibility, fees, estimated processing time, step-by-step instructions, required documents, official portal URL (copyable), and a **Start Application** button.
- **ApplicationsScreen (Track):** Lists all tracked applications with search, status filter chips, progress indicators, and a button to add a new record.
- **ApplicationFormScreen:** Validated form to create or edit an application (title, service category, status, reference/acknowledgement number, office/portal, submission date, deadline, fee, notes).
- **ApplicationDetailScreen:** Full record view with a status timeline stepper, interactive required-documents checklist, status update dialog with timestamped history log, edit, and delete (with confirmation).
- **DocumentsScreen (Organize):** Personal document index and readiness tracker (`Have It`, `Missing`, `Expiring Soon`, `Expired`) with category filters, search, and expiry alerts.
- **DocumentFormScreen:** Validated form (or modal sheet) to add or edit a document record (name, type, issuing authority, optional masked reference, issue/expiry dates, status, notes).
- **SettingsScreen (from AppBar icon):** Controls Light / Dark / System theme, sample data loader/reset, copy-to-clipboard summary export, privacy notice, and app version info.

---

## 3. Data Model & Offline-First Persistence

### Storage Approach
- **100% offline-first** — no login, no server, and no internet connection required.
- Uses **`shared_preferences`** with JSON serialization (`dart:convert`).
  - Works reliably on **both Android and Chrome (web preview)** without extra native database setup.
  - Easy for a beginner to read, debug, and test.
  - Instant reads/writes for personal application and document records.
- **State management:** Built-in Flutter `ChangeNotifier` + `ListenableBuilder` via a single `AppStore` class (simple, transparent, zero extra state-library overhead).
- **Dependencies kept minimal:**
  - `shared_preferences` (local offline persistence)
  - `intl` (consistent date formatting)
  - `flutter_test` & `flutter_lints` (standard template tooling)

### Storage Keys
- `applya_applications_v1` — JSON list of `ApplicationRecord`
- `applya_documents_v1` — JSON list of `DocumentRecord`
- `applya_theme_mode_v1` — `"system"` | `"light"` | `"dark"`
- `applya_onboarding_seeded_v1` — boolean flag for optional sample data state

### Core Models

1. **`GovernmentService`** *(built-in local catalog, read-only)*
   - `id`, `name`, `category` (`Identity`, `Transport`, `Certificates`, `Education & Welfare`, `Civic & Property`)
   - `shortDescription`, `overview`, `eligibility` (`List<String>`)
   - `requiredDocuments` (`List<String>`)
   - `steps` (`List<String>`)
   - `estimatedFee`, `estimatedTime`, `officialPortalUrl`

2. **`ApplicationRecord`** *(user-managed, persisted locally)*
   - `id`, `serviceId` (nullable for custom entries), `title`, `category`
   - `status` enum: `draft`, `docsReady`, `submitted`, `underReview`, `approved`, `rejected`
   - `referenceNumber` (optional), `officeOrPortal` (optional)
   - `submissionDate` (nullable `DateTime`), `deadline` (nullable `DateTime`)
   - `feePaid` (optional `double`), `notes`
   - `checklist` (`List<ChecklistItem>`), `history` (`List<StatusHistoryEntry>`)
   - `createdAt`, `updatedAt`

3. **`ChecklistItem`**
   - `id`, `label`, `isCompleted`, `linkedDocumentId` (nullable)

4. **`StatusHistoryEntry`**
   - `id`, `status`, `note`, `timestamp`

5. **`DocumentRecord`** *(user-managed metadata & readiness tracker, persisted locally)*
   - `id`, `name`, `category` (`Identity`, `Address`, `Birth & Age`, `Income & Tax`, `Education`, `Photo & Signature`, `Other`)
   - `issuingAuthority` (optional), `referenceHint` (optional masked/last-4 note — privacy-friendly)
   - `issueDate` (nullable `DateTime`), `expiryDate` (nullable `DateTime`)
   - `status` enum: `available`, `missing`, `pending`, `expired`
   - `notes`, `updatedAt`

> **Privacy design note:** APPLYA stores only citizen-entered metadata and checklist records on the device itself. It includes a clear notice advising users not to enter passwords or sensitive full ID numbers in plain notes.

### Built-in Service Catalog (12 Starter Services)
1. Passport Application / Renewal *(Identity)*
2. PAN Card (New / Correction) *(Identity)*
3. Aadhaar Details Update *(Identity)*
4. Voter ID Registration / Update *(Identity)*
5. Driving License (Learner / Permanent) *(Transport)*
6. Vehicle Registration Renewal / RC Transfer *(Transport)*
7. Birth Certificate *(Certificates)*
8. Income Certificate *(Certificates)*
9. Community / Caste Certificate *(Certificates)*
10. Residence / Domicile Certificate *(Civic & Property)*
11. Ration Card Application / Update *(Education & Welfare)*
12. Student Scholarship Application *(Education & Welfare)*

---

## 4. Theme & Folder Structure

### Material 3 Theme (Light + Dark)
- **Design feel:** Clean, trustworthy civic organizer — high contrast, generous spacing, rounded cards (`12–16px`), crisp typography, clear status pills.
- **Seed color:** Civic Indigo (`#1E40AF`) with Teal secondary accents (`#0F766E`).
- **Status colors:**
  - `Draft`: Neutral Slate
  - `Docs Ready`: Blue / Indigo
  - `Submitted`: Amber / Orange
  - `Under Review`: Deep Purple / Cyan
  - `Approved`: Green
  - `Rejected`: Red
- **Full Light & Dark mode** following Material 3 `ColorScheme.fromSeed`, controlled from `SettingsScreen` and persisted locally.

### `Source-Code/lib/` Folder Structure

```text
Source-Code/
  lib/
    main.dart                          # Entry point, initializes storage & AppStore
    app.dart                           # MaterialApp, theme binding, AppShell
    data/
      service_catalog.dart             # 12 built-in government services & helper filters
      sample_data.dart                 # Optional beginner-friendly demo applications/docs
    models/
      application_record.dart          # ApplicationRecord, ApplicationStatus, ChecklistItem, StatusHistoryEntry
      document_record.dart             # DocumentRecord, DocumentStatus, DocumentCategory
      government_service.dart          # GovernmentService, ServiceCategory
    services/
      storage_service.dart             # shared_preferences wrapper (JSON load/save)
      app_store.dart                   # ChangeNotifier state store & business logic
    theme/
      app_theme.dart                   # Material 3 light & dark themes, status color helpers
    utils/
      date_formatters.dart             # Date formatting & relative deadline helpers
      export_formatter.dart            # Plain-text summary export for clipboard
    widgets/
      status_badge.dart                # Colored status pill widget
      empty_state_view.dart            # Friendly empty-state card with CTA
      summary_metric_card.dart         # Dashboard KPI counter card
      deadline_tile.dart               # Upcoming deadline list tile
      confirm_dialog.dart              # Reusable delete/reset confirmation dialog
    screens/
      app_shell.dart                   # Scaffold with 4-tab NavigationBar & Settings button
      home_screen.dart                 # Dashboard overview
      services_screen.dart             # Discover & search government services
      service_detail_screen.dart       # Service requirements, steps & Start Application
      applications_screen.dart         # Track, search & filter applications
      application_form_screen.dart     # Add / edit application record
      application_detail_screen.dart   # Status timeline, checklist, history log
      documents_screen.dart            # Document organizer & expiry tracker
      document_form_screen.dart        # Add / edit document record
      settings_screen.dart             # Theme toggle, sample data, export, privacy, about
  test/
    unit/
      models_test.dart                 # JSON serialization & model helper tests
      app_store_test.dart              # CRUD, filtering, checklist & status history tests
    widget/
      app_smoke_test.dart              # Navigation & core screen rendering tests
```

---

## 5. Milestones (M1–M6)

Each milestone is a small, working, testable, commit-ready increment and produces one screenshot in `assets/screenshots/`.

| Milestone | Scope / What It Delivers | Screenshot | Verification |
|---|---|---|---|
| **M1** | Material 3 light/dark `AppTheme`, 4-tab `AppShell` navigation (`Home`, `Services`, `Applications`, `Documents`), `SettingsScreen` theme switcher, base placeholder views, dependencies (`shared_preferences`, `intl`). | `assets/screenshots/01-home-shell.png` | `flutter analyze` + `flutter test` |
| **M2** | Data models (`GovernmentService`, `ApplicationRecord`, `DocumentRecord`), JSON serialization, `StorageService` (`shared_preferences`), `ServiceCatalog` (12 services), `AppStore` (`ChangeNotifier`), and initial unit tests. | `assets/screenshots/02-services-catalog.png` | `flutter analyze` + `flutter test` |
| **M3** | Full `ServicesScreen` (search, category chips, cards) and `ServiceDetailScreen` (eligibility, steps, fees, timeline, required documents, copyable portal URL, **Start Application** pre-filled creation). | `assets/screenshots/03-service-detail.png` | `flutter analyze` + `flutter test` |
| **M4** | Full `ApplicationsScreen` (search, status filter chips), `ApplicationFormScreen` (validated add/edit + date pickers), `ApplicationDetailScreen` (status stepper, interactive checklist, timestamped status history, edit/delete confirmation). | `assets/screenshots/04-applications-detail.png` | `flutter analyze` + `flutter test` |
| **M5** | Full `DocumentsScreen` & `DocumentFormScreen` (CRUD, status badges, expiry alerts, category filter, auto-matching hints with application checklists) + live `HomeScreen` dashboard (KPI cards, deadlines, missing docs alert, recent activity). | `assets/screenshots/05-documents-dashboard.png` | `flutter analyze` + `flutter test` |
| **M6** | Final polish: dark mode contrast & accessibility pass, `SettingsScreen` (clipboard summary export, sample data loader/clear, privacy notice, version info), edge-case validation, empty states, full test suite expansion. | `assets/screenshots/06-settings-dark-mode.png` | `flutter analyze` + `flutter test` |

### Post-Milestone Step
- **Step 5 — Release build:** Final `flutter analyze` and `flutter test`, then `flutter build apk --release` and `flutter build appbundle --release`, copying outputs to `apk/applya-1.0.0.apk` and `apk/applya-1.0.0.aab` (kept untracked in Git unless explicitly requested).

### Expected Commit Progression (No Keylogger)
Using the repository's 2-commit checkpoint workflow (change commit + `docs(changelog)` commit via `update_changelog.py --no-keylog`):
- Existing commits: `2`
- Step 2 (`IMPLEMENTATION_PLAN.md`): `2`
- Step 3 (`Source-Code/` scaffold & skeleton): `2`
- Step 4 (M1–M6, 6 milestones): `12`
- Step 5 (final release report / docs): `2`
- **Target total:** `20` meaningful commits, `6` screenshots.

---

## 6. Verification Strategy (Every Milestone)

At every milestone **M1–M6**:
1. Run `flutter analyze` inside `Source-Code/` → must finish with **0 errors**.
2. Run `flutter test` inside `Source-Code/` → all unit and widget tests must **pass**.
3. Run `flutter run -d chrome --web-port=8080` and capture the milestone screenshot into `assets/screenshots/NN-short-name.png` (if capture fails, record `"screenshot not captured"` honestly — never fabricate).
4. List changed files and ask `"Commit these files?"` with a suggested message; wait for approval before staging, committing, or pushing.
5. Update `CHANGELOG.md` using `--no-keylog` (no keylogger interaction).

---

## 7. Risks & Open Questions

| Risk / Question | Impact | Mitigation / Action |
|---|---|---|
| **Flutter `master` channel (`3.52.0-0.2.pre`)** | Pre-release SDK can occasionally conflict with pub packages. | Keep dependencies minimal (`shared_preferences`, `intl`). If compatibility issues appear, recommend switching to Flutter `stable`. |
| **`adb` not on `PATH` & unset `ANDROID_HOME` / `JAVA_HOME`** | CLI `adb devices` fails and Gradle might need explicit paths on Android builds. | Verify `flutter doctor` in your own terminal before Android APK/AAB builds; add `platform-tools` to `PATH` when testing on a device. |
| **Branch name (`main` vs `master`)** | `PROMPT.md` references `master`, while this repository uses `main`. | Always push to `main`. |
| **`.gitignore` missing `*.log`** | Existing template already tracks a `.log` file and `klog_main.exe`. | Do not touch or execute anything under `setup/keylogger/`. Optionally ignore `*.log` later if you approve editing `.gitignore`. |
| **Release signing** | Default Flutter release builds use debug signing config (as noted in `apk/README.md`). | Fine for local/testing APKs; configure a private release keystore before publishing to Google Play. |
| **Official government service rules change** | Fees, forms, and portals vary by state and change over time. | Clearly label the built-in catalog as **general reference guidance** and remind users to confirm final details on the official portal. |
| **Sensitive citizen data** | Users may be tempted to type full ID numbers or passwords in notes. | Show a clear privacy notice and encourage using masked hints (e.g., last 4 digits only). |
| **Document file attachments** *(open question)* | Users might want to attach actual PDF/photo scans later. | Keep v1.0.0 as a fast, reliable metadata & checklist organizer (works on Android + Web). File/photo attachments can be added as a future v1.1 enhancement once core workflows are solid. |
