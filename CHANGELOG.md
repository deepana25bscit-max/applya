# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [e46e026] - 2026-12-27 20:28:53 IST

- **Progression**: `bc0bbf4` --> `1eeead6` --> `e46e026`
- **Old Commit Hash**: `bc0bbf4` (changelog commit: `1eeead6`)
- **New Commit Hash**: `e46e026`
- **Timestamp (IST)**: `2026-12-27 20:28:53 IST`
- **Commit Message**: `chore(android): record Flutter Gradle migrator properties`

### Progression Summary
Recorded Flutter Gradle migrator properties (android.builtInKotlin=false and android.newDsl=false) in Source-Code/android/gradle.properties.
Verified flutter analyze (0 issues) and flutter test (36/36 passed) during final testing.

---

## [bc0bbf4] - 2026-12-27 20:12:26 IST

- **Progression**: `7d713eb` --> `cddf4ea` --> `bc0bbf4`
- **Old Commit Hash**: `7d713eb` (changelog commit: `cddf4ea`)
- **New Commit Hash**: `bc0bbf4`
- **Timestamp (IST)**: `2026-12-27 20:12:26 IST`
- **Commit Message**: `feat(app): add local storage and polish UI, buttons, and navigation`

### Progression Summary
Added shared_preferences local persistence via StorageService and ApplicationRecord for profile, checklists, applications, and notification read status.
Polished AppTheme (buttons, snackbars, dialogs, error readability), EmptyStateView recovery actions, loading states, and consistent AppBar back navigation.
Connected ServicesScreen to EligibilityCheckerScreen and DocumentChecklistScreen, ProfileScreen to SettingsScreen, and verified flutter analyze (0 issues) and 36/36 tests.

---

## [7d713eb] - 2026-12-27 19:10:41 IST

- **Progression**: `3243fbb` --> `7cda514` --> `7d713eb`
- **Old Commit Hash**: `3243fbb` (changelog commit: `7cda514`)
- **New Commit Hash**: `7d713eb`
- **Timestamp (IST)**: `2026-12-27 19:10:41 IST`
- **Commit Message**: `feat(settings): add Settings and Help screen`

### Progression Summary
Built SettingsScreen with Dark mode toggle, Notification settings sheet, Privacy Policy, Terms and Conditions, Help and Support, About APPLYA, and App version.
Added settings_screen_test.dart covering all toggles, dialogs, and wide-screen layout.
Verified flutter analyze (0 issues) and flutter test (31/31 passed).

---

## [3243fbb] - 2026-12-27 19:06:26 IST

- **Progression**: `c59b860` --> `231a7ce` --> `3243fbb`
- **Old Commit Hash**: `c59b860` (changelog commit: `231a7ce`)
- **New Commit Hash**: `3243fbb`
- **Timestamp (IST)**: `2026-12-27 19:06:26 IST`
- **Commit Message**: `feat(profile): enhance Profile screen with edit, shortcuts, and logout`

### Progression Summary
Enhanced ProfileScreen with initials avatar, full name, email, mobile number, Edit Profile dialog, My Applications shortcut, Settings sheet, and Logout.
Connected My Applications shortcut to AppShell tab navigation and added profile_screen_test.dart.
Verified flutter analyze (0 issues) and flutter test (28/28 passed).

---

## [c59b860] - 2026-12-27 18:54:36 IST

- **Progression**: `6931c37` --> `3512b39` --> `c59b860`
- **Old Commit Hash**: `6931c37` (changelog commit: `3512b39`)
- **New Commit Hash**: `c59b860`
- **Timestamp (IST)**: `2026-12-27 18:54:36 IST`
- **Commit Message**: `feat(notifications): add Notifications screen and connect bell icon`

### Progression Summary
Built NotificationsScreen with sample alerts for Missing documents, Application status updated, Application approved, and Application submitted.
Added Mark as read and Mark all read actions with live unread state sync to AppShell's notification bell icon.
Added notifications_screen_test.dart and updated app_smoke_test.dart; verified flutter analyze (0 issues) and flutter test (24/24 passed).

---

## [6931c37] - 2026-12-27 18:40:29 IST

- **Progression**: `83ec72d` --> `c31ce13` --> `6931c37`
- **Old Commit Hash**: `83ec72d` (changelog commit: `c31ce13`)
- **New Commit Hash**: `6931c37`
- **Timestamp (IST)**: `2026-12-27 18:40:29 IST`
- **Commit Message**: `feat(applications): add Application Details screen with timeline`

### Progression Summary
Built ApplicationDetailScreen showing service name, application number, submission date, status badge, submitted documents, progress timeline, and Back buttons.
Connected ApplicationsScreen's View Details button to navigate directly to ApplicationDetailScreen with sample data.
Updated applications_screen_test.dart and verified flutter analyze (0 issues) and flutter test (21/21 passed).

---

## [83ec72d] - 2026-12-27 18:32:42 IST

- **Progression**: `e2c6a9b` --> `c2b9965` --> `83ec72d`
- **Old Commit Hash**: `e2c6a9b` (changelog commit: `c2b9965`)
- **New Commit Hash**: `83ec72d`
- **Timestamp (IST)**: `2026-12-27 18:32:42 IST`
- **Commit Message**: `feat(applications): add My Applications cards and status filters`

### Progression Summary
Updated ApplicationsScreen with All, Pending, Approved, and Rejected filter chips and 5 sample records.
Added application cards showing service name, application number, submission date, current status badge, and View Details bottom sheet.
Added 3 widget tests in applications_screen_test.dart and verified flutter analyze (0 issues) and flutter test (21/21 passed).

---

## [e2c6a9b] - 2026-12-27 18:28:46 IST

- **Progression**: `bb7b29a` --> `a5a5fb4` --> `e2c6a9b`
- **Old Commit Hash**: `bb7b29a` (changelog commit: `a5a5fb4`)
- **New Commit Hash**: `e2c6a9b`
- **Timestamp (IST)**: `2026-12-27 18:28:46 IST`
- **Commit Message**: `feat(documents): add Required Documents Checklist screen with local storage`

### Progression Summary
Added shared_preferences dependency and StorageService to persist checklist completion per service locally.
Built DocumentChecklistScreen with service selector, progress hero card, All/Pending/Completed filters, and reset.
Added 3 widget tests using mocked SharedPreferences and verified flutter analyze (0 issues) and flutter test (18/18 passed).

---

## [bb7b29a] - 2026-12-27 18:24:45 IST

- **Progression**: `b151fc1` --> `4ff5c7d` --> `bb7b29a`
- **Old Commit Hash**: `b151fc1` (changelog commit: `4ff5c7d`)
- **New Commit Hash**: `bb7b29a`
- **Timestamp (IST)**: `2026-12-27 18:24:45 IST`
- **Commit Message**: `feat(eligibility): add sample Eligibility Checker screen`

### Progression Summary
Added sample eligibility rules and dropdown options for age, education, annual family income, and state.
Built EligibilityCheckerScreen with form validation, sample-only notice banner, Check Eligibility results, and reset.
Added 3 widget tests and verified flutter analyze (0 issues) and flutter test (15/15 passed).

---

## [b151fc1] - 2026-12-27 18:16:46 IST

- **Progression**: `89df62c` --> `eea75b6` --> `b151fc1`
- **Old Commit Hash**: `89df62c` (changelog commit: `eea75b6`)
- **New Commit Hash**: `b151fc1`
- **Timestamp (IST)**: `2026-12-27 18:16:46 IST`
- **Commit Message**: `feat(services): add 5-category Government Services screen`

### Progression Summary
Added ServiceCatalog with 5 categories (Identity, Certificates, Education, Employment, Welfare) and 15 sample government services.
Created reusable ServiceCategoryCard widget and updated ServicesScreen with responsive category cards, search, and details bottom sheet.
Updated Services tab widget tests and verified flutter analyze (0 issues) and flutter test (12/12 passed).

---

## [89df62c] - 2026-12-27 18:12:55 IST

- **Progression**: `8c6254f` --> `71cd33f` --> `89df62c`
- **Old Commit Hash**: `8c6254f` (changelog commit: `71cd33f`)
- **New Commit Hash**: `89df62c`
- **Timestamp (IST)**: `2026-12-27 18:12:55 IST`
- **Commit Message**: `feat(ui): add APPLYA dashboard and 4-tab bottom navigation`

### Progression Summary
Built APPLYA's sample-data HomeScreen dashboard with welcome card, service search, status summary, quick access services, My Applications, and Recent Activities.
Created reusable ApplyaBottomNavBar, StatusBadge, SummaryMetricCard, ServiceQuickCard, SectionHeader, and EmptyStateView widgets.
Added dedicated ServicesScreen, ApplicationsScreen, and ProfileScreen inside AppShell's IndexedStack and verified 12/12 widget tests pass.

---

## [8c6254f] - 2026-12-27 18:01:56 IST

- **Progression**: `deb1e93` --> `f691e63` --> `8c6254f`
- **Old Commit Hash**: `deb1e93` (changelog commit: `f691e63`)
- **New Commit Hash**: `8c6254f`
- **Timestamp (IST)**: `2026-12-27 18:01:56 IST`
- **Commit Message**: `feat(ui): add responsive APPLYA registration screen`

### Progression Summary
Added responsive RegisterScreen reusing APPLYA's blue-and-white theme, ApplyaLogo, AuthTextField, and PrimaryActionButton.
Included full name, email, mobile number, password, confirm password with visibility toggles, terms checkbox with dialog, and Login navigation.
Wired LoginScreen's Create account link to RegisterScreen and expanded widget tests to 7 passing (flutter analyze: 0 issues).

---

## [deb1e93] - 2026-12-27 17:52:04 IST

- **Progression**: `a94cbc8` --> `9033411` --> `deb1e93`
- **Old Commit Hash**: `a94cbc8` (changelog commit: `9033411`)
- **New Commit Hash**: `deb1e93`
- **Timestamp (IST)**: `2026-12-27 17:52:04 IST`
- **Commit Message**: `feat(ui): add responsive APPLYA login screen`

### Progression Summary
Added responsive blue-and-white Material 3 theme and reusable ApplyaLogo, AuthTextField, and PrimaryActionButton widgets.
Built LoginScreen with email/password validation, password visibility toggle, remember me, forgot password dialog, and create account link.
Wired ApplyaApp to LoginScreen and added 4 passing widget tests (flutter analyze: 0 issues).

---

## [a94cbc8] - 2026-12-27 17:43:42 IST

- **Progression**: `953fe45` --> `64da711` --> `a94cbc8`
- **Old Commit Hash**: `953fe45` (changelog commit: `64da711`)
- **New Commit Hash**: `a94cbc8`
- **Timestamp (IST)**: `2026-12-27 17:43:42 IST`
- **Commit Message**: `chore(scaffold): create Flutter project and APPLYA skeleton`

### Progression Summary
Scaffolded the Flutter project (applya, com.example.applya, android + web) in Source-Code/.
Created the planned lib/ and test/ folder/file skeleton matching IMPLEMENTATION_PLAN.md.
Verified flutter analyze (no issues) and flutter test (1 smoke test passed).

---

## [953fe45] - 2026-12-27 17:36:47 IST

- **Progression**: `6b34721` --> `953fe45`
- **Old Commit Hash**: `6b34721`
- **New Commit Hash**: `953fe45`
- **Timestamp (IST)**: `2026-12-27 17:36:47 IST`
- **Commit Message**: `docs(plan): add APPLYA implementation plan`

### Progression Summary
Added IMPLEMENTATION_PLAN.md covering APPLYA's goal, screens, and 4-tab navigation.
Defined the offline-first data model using shared_preferences, JSON, and Material 3 light/dark theme.
Outlined milestones M1 through M6, screenshot targets, testing checks, and known setup risks.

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
