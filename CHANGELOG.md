# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [87d4cd8] - 2026-12-26 09:52:09 IST

- **Progression**: `0b991fb` --> `c73ebb7` --> `87d4cd8`
- **Old Commit Hash**: `c73ebb7`
- **New Commit Hash**: `87d4cd8`
- **Timestamp (IST)**: `2026-12-26 09:52:09 IST`
- **Commit Message**: `feat(release): polish UI, wire shelters route, and update web manifest`

### Progression Summary
Updated web/manifest.json with FurryFriends Adopt branding, description, and warm color scheme (#FAF7F4 / #E06D44).
Wrapped SheltersScreen in a Scaffold/AppBar, wired AppRoutes.shelters in main.dart, and linked Partner Shelters from ProfileScreen.
Added Image.network fallback rendering in PetCard, duplicate-application awareness in PetDetailScreen, and overflow-safe headers in HomeScreen.
Verified with flutter pub get, flutter analyze (0 issues), flutter test (8/8 passing), flutter build web --release, and flutter build apk --release (50.1 MB).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 10 finalization and release builds.
All 7 modified files in Source-Code/ were verified alongside clean release builds for both Android APK and Chrome Web.

---

## [0b991fb] - 2026-12-24 23:43:59 IST

- **Progression**: `4b681a0` --> `d01f35f` --> `0b991fb`
- **Old Commit Hash**: `d01f35f`
- **New Commit Hash**: `0b991fb`
- **Timestamp (IST)**: `2026-12-24 23:43:59 IST`
- **Commit Message**: `feat(admin): add profile editing, shelter management, and admin dashboard`

### Progression Summary
Added EditProfileScreen and extended UserProvider and AuthRepository to edit and persist user details locally alongside Adoption History on ProfileScreen.
Added ShelterManagementScreen with local add, edit, and delete pet listing CRUD persisted via PetProvider and PetRepository.
Created AdminDashboardScreen showing total users, total pets, applications, status breakdowns, and direct Pending/Approve/Reject controls.
Wired new routes in main.dart and verified all changes with flutter analyze (0 issues) and flutter test (8/8 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 9 development.
All 11 created and updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [4b681a0] - 2026-12-24 23:38:15 IST

- **Progression**: `fc4af1e` --> `c37ee1f` --> `4b681a0`
- **Old Commit Hash**: `c37ee1f`
- **New Commit Hash**: `4b681a0`
- **Timestamp (IST)**: `2026-12-24 23:38:15 IST`
- **Commit Message**: `feat(tracking): add application tracking and notifications`

### Progression Summary
Added NotificationRepository, NotificationProvider, AdoptionProvider, and ApplicationStatusBadge for local application tracking and status alerts.
Created ApplicationsScreen, ApplicationDetailScreen (with Approve/Reject demo review controls), and NotificationsScreen with mark-read support.
Integrated a notifications bell badge into HomeShellScreen, added My Applications and Notifications links to ProfileScreen, and logged submission notifications.
Wired providers and routes in main.dart and verified all flows with flutter analyze (0 issues) and flutter test (7/7 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 8 development.
All 15 created and updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [fc4af1e] - 2026-12-24 23:19:00 IST

- **Progression**: `402fb9f` --> `173c5b7` --> `fc4af1e`
- **Old Commit Hash**: `173c5b7`
- **New Commit Hash**: `fc4af1e`
- **Timestamp (IST)**: `2026-12-24 23:19:00 IST`
- **Commit Message**: `feat(adoption): add adoption application and home suitability questionnaire`

### Progression Summary
Added AdoptionApplicationScreen with applicant contact fields, pet-care experience, family details, home type, and environment suitability checks.
Extended AdoptionApplicationModel and Validators (age, phone) to persist and validate questionnaire submissions locally.
Connected PetDetailScreen's Adopt Now action to AppRoutes.applyAdoption in main.dart and added a submission confirmation view.
Verified all changes with flutter analyze (0 issues) and flutter test (6/6 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 7 development.
All 7 created and updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [402fb9f] - 2026-12-24 23:15:35 IST

- **Progression**: `03a7533` --> `0bd2221` --> `402fb9f`
- **Old Commit Hash**: `0bd2221`
- **New Commit Hash**: `402fb9f`
- **Timestamp (IST)**: `2026-12-24 23:15:35 IST`
- **Commit Message**: `feat(details): add Adopt Now request flow and Favorites action`

### Progression Summary
Enhanced PetDetailScreen with a large visual header, location row, Adopt Now button, and Add/Remove Favorites toggle button.
Added _AdoptRequestDialog to validate applicant info and persist AdoptionApplicationModel locally via AdoptionRepository.
Wired services.adoptionRepository into PetDetailScreen from main.dart and verified Favorites persistence across simulated app restarts.
Validated all changes with flutter analyze (0 issues) and flutter test (6/6 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 6 development.
All 3 updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [03a7533] - 2026-12-24 23:08:30 IST

- **Progression**: `20da9b1` --> `6991efe` --> `03a7533`
- **Old Commit Hash**: `6991efe`
- **New Commit Hash**: `03a7533`
- **Timestamp (IST)**: `2026-12-24 23:08:30 IST`
- **Commit Message**: `feat(listings): add search, age/gender/location filters, and sorting`

### Progression Summary
Added createdAtIso timestamps to PetModel and SampleData for deterministic Newest and Oldest pet sorting.
Extended PetProvider with age group, gender, and location filters, sort ordering, and resetFilters support.
Updated DiscoverPetsScreen with category chips (Dogs, Cats, Rabbits, Birds), attribute filter dropdowns, and a scrollable empty state.
Verified all changes with flutter analyze (0 issues) and flutter test (5/5 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 5 development.
All 6 updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [20da9b1] - 2026-12-24 23:04:55 IST

- **Progression**: `4e11f2c` --> `174d6e2` --> `20da9b1`
- **Old Commit Hash**: `174d6e2`
- **New Commit Hash**: `20da9b1`
- **Timestamp (IST)**: `2026-12-24 23:04:55 IST`
- **Commit Message**: `feat(home): add home screen, categories, and 4-tab navigation`

### Progression Summary
Added HomeScreen with a personalized user welcome banner, live pet search bar, 4 category tiles (Dogs, Cats, Rabbits, Birds), Featured Pets carousel, and Recently Added grid.
Created UserProvider and ProfileScreen displaying user details, favorites count, local demo mode, and a working Sign Out flow.
Updated HomeShellScreen to a responsive 4-tab layout (Home, Explore, Favorites, Profile) and added Kiwi the Budgerigar to SampleData.
Verified all changes with flutter analyze (0 issues) and flutter test (4/4 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 4 development.
All 9 created and updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [4e11f2c] - 2026-12-24 23:01:15 IST

- **Progression**: `4726658` --> `7831cd5` --> `4e11f2c`
- **Old Commit Hash**: `7831cd5`
- **New Commit Hash**: `4e11f2c`
- **Timestamp (IST)**: `2026-12-24 23:01:15 IST`
- **Commit Message**: `feat(auth): add login, registration, and forgot password screens`

### Progression Summary
Extended LocalAuthRepository with local demo account persistence, credential validation, registration, and demo password reset.
Added RegisterScreen and ForgotPasswordScreen with form validation, password visibility toggles, and shared AuthMessageBanner feedback.
Updated LoginScreen with demo account sign-in, inline error handling, forgot password navigation, and Wrap layout for narrow screens.
Wired new routes in main.dart and verified all flows with flutter analyze (0 issues) and flutter test (4/4 passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the latest keylogger file on disk from the earlier Flutter PATH setup.
No new keylogger entries were recorded during Prompt 3 development.
All 9 created and updated Dart files in Source-Code/ were authored and verified in this session with flutter analyze and widget tests.

---

## [4726658] - 2026-12-24 22:52:44 IST

- **Progression**: `8720f9e` --> `1c0da26` --> `4726658`
- **Old Commit Hash**: `442c210`
- **New Commit Hash**: `4726658`
- **Timestamp (IST)**: `2026-12-24 22:52:44 IST`
- **Commit Message**: `feat(onboarding): add splash, onboarding, and login screens`

### Progression Summary
Added the animated SplashScreen displaying the FurryFriends Adopt logo and "Find Your Forever Friend" tagline.
Implemented the 3-page OnboardingScreen (Discover Pets, Meet Your Match, Adopt with Love) with Skip, Next, Get Started, and animated page indicators.
Added OnboardingRepository backed by LocalStorageService to persist onboarding completion locally without Firebase.
Built the responsive LoginScreen with local sign-in and guest access, wired routes in main.dart, and verified with flutter analyze and flutter test.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) remains the newest log on disk from the earlier Flutter PATH setup in VS Code.
No new keylogger entries were recorded during this session's onboarding and login implementation.
All 10 created and modified Dart files in Source-Code/ were authored and verified via flutter analyze and widget tests in the agent session.

---

## [8720f9e] - 2026-12-24 22:40:26 IST

- **Progression**: `0bc95d4` --> `8720f9e`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `8720f9e`
- **Timestamp (IST)**: `2026-12-24 22:40:26 IST`
- **Commit Message**: `feat(setup): scaffold FurryFriends Adopt Flutter project`

### Progression Summary
Scaffolded the FurryFriends Adopt Flutter application inside Source-Code/ targeting Android and Chrome Web.
Added clean modular folders for constants, models, local storage, repositories, services, providers, widgets, screens, and utils.
Configured an offline-first architecture with SharedPreferences and local sample data, ready for future Firebase integration.
Verified the setup with flutter pub get, flutter analyze (0 issues), and flutter test (all tests passing).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-24__22-09-51.log (577 bytes) records the user checking Flutter SDK availability in VS Code.
It shows typing `flutter --version`, testing `C:\src\flutter\bin\flutter.bat`, and opening `sysdm.cpl` via the Windows Run dialog to configure PATH.
The earlier log 2026-12-24__21-19-54.log (1,040 bytes) precedes the SDK setup.
The Source-Code/ Flutter scaffolding and architecture files in this commit were generated and verified in the agent session after Flutter was added to PATH.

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
