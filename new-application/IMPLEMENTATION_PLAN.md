# IMPLEMENTATION_PLAN.md — FurryFriends

## 1. Goal (restated)
- **App name:** FurryFriends
- **Statement:** Develop a pet adoption application that helps users discover and adopt rescued pets from local animal shelters. Include pet listings, search and filter options, pet profiles, adopter registration, adoption request submission, request tracking, and an admin dashboard. Create a user-friendly, responsive interface.
- **User-requested UI requirements:** Attractive welcome banner with a friendly pet theme; heading "Find Your Forever Friend"; short introduction about pet adoption; display Dogs and Cats categories; featured pets with images, names, ages and breeds; "Adopt Now" buttons; navigation bar for Home, Pets, Favorites and Profile; modern, clean, mobile-friendly, responsive design. Preserve the existing Dog Names page and its search functionality.
- **Outcome (done):** A user can open the app, see a welcoming Home screen, browse Dogs/Cats/featured pets, search/filter listings, view pet profiles, save favorites, register as an adopter, submit an adoption request, track request status, and an admin can review/manage requests from a dashboard. The existing top-level Dog Names page (`new-application/Source-Code/index.html`) and its search functionality remain untouched, and the Flutter app also includes a Dog Names page with working search. The app runs on Chrome (`flutter run -d chrome --web-port=8080`) with a responsive Material 3 UI.

## 2. Screens (one line each) and bottom navigation

### Bottom navigation (4 tabs, persistent shell) — as requested
| Tab | Icon (Material) | Screen | Purpose |
|---|---|---|---|
| Home | `home` | HomeScreen | Welcome banner, intro, Dogs/Cats categories, featured pets, Adopt Now CTAs |
| Pets | `pets` | PetsScreen | Full pet listings with search/filter and navigation to pet profiles |
| Favorites | `favorite` | FavoritesScreen | Saved/favorited pets for quick access |
| Profile | `person` | ProfileScreen | Adopter registration/profile + access to My Requests, Admin Dashboard, Dog Names |

### Screens
| Screen | Route/Access | One-line description |
|---|---|---|
| HomeShell | `/` | Bottom-nav shell hosting the 4 main tabs (Home, Pets, Favorites, Profile). |
| HomeScreen | tab 1 | Friendly pet-themed welcome banner, "Find Your Forever Friend" heading, short intro, Dogs/Cats category cards, featured pets with image/name/age/breed and "Adopt Now" buttons. |
| PetsScreen | tab 2 | Pet listing grid/list with search bar and filters (species/category, size, status). |
| PetDetailScreen | push from Home/Pets/Favorites | Full pet profile (image/avatar, name, age, breed, bio, shelter, health, gender/size) with "Adopt Now" CTA. |
| RequestFormScreen | push from detail/"Adopt Now" | Adoption request form (prefilled from adopter profile) with validation and submit. |
| FavoritesScreen | tab 3 | Favorited pets list/grid with empty state and quick navigation to details. |
| ProfileScreen | tab 4 | Adopter registration/edit form saved locally; links to My Requests, Admin Dashboard, and Dog Names page. |
| MyRequestsScreen | push from Profile | Request tracking list with status chips, timestamps, and empty state. |
| AdminScreen | push from Profile | Admin dashboard cards (counts) + request queue with approve/reject actions. |
| DogNamesScreen | push from Profile/Home utility link | Preserved Dog Names page (20 names) with working search functionality inside Flutter app. |

## 3. Data model and local persistence (offline-first)
- **No backend / no login.** All data is local and works offline.
- **Models (`lib/models/`):**
  - `Pet` — `id`, `name`, `species` (`dog`/`cat`), `breed`, `ageMonths`, `ageLabel`, `gender`, `size` (small/medium/large), `shelterName`, `location`, `description`, `healthNotes`, `imageUrl`/local asset or deterministic avatar seed, `status` (`available`/`pending`/`adopted`), `isFeatured`.
  - `Adopter` — `fullName`, `email`, `phone`, `address`, `housingType`, `hasOtherPets`, `notes`.
  - `AdoptionRequest` — `id`, `petId`, `petName`, `adopterName`, `adopterEmail`, `adopterPhone`, `message`, `status` (`pending`/`approved`/`rejected`), `createdAtIso`.
- **Seed data:** `lib/data/pet_repository.dart` contains a seeded local catalog (12-16 pets, mix of dogs/cats, featured flags, ages/breeds/images). Dog names preserved in `lib/data/dog_names.dart` (mirrors existing names) for DogNamesScreen.
- **Persistence:** `shared_preferences` via `lib/data/local_store.dart`.
  - `adopter_profile` (JSON string)
  - `adoption_requests` (JSON string list)
  - `favorite_pet_ids` (JSON string list)
  - `pet_status_overrides` (JSON map) for admin decisions
- **State:** built-in Flutter state (`ChangeNotifier` + `ListenableBuilder`/`InheritedNotifier`) in `lib/data/app_state.dart`; minimal deps (`shared_preferences` only).

## 4. Theme and folder structure

### Theme (Material 3, light + dark)
- `useMaterial3: true`; modern, clean, friendly pet-care palette.
- Seed color: warm teal/green (`Color(0xFF2E7D6B)`) with soft amber/orange accent for "Adopt Now"/highlights.
- Light and dark `ColorScheme.fromSeed` variants; rounded cards, soft surfaces, readable typography.
- Responsive layout: mobile-first, constrained max width on wide screens, wrap/grid adaptions for web.
- Theme defined in `lib/theme/app_theme.dart`.

### Folder-by-folder file structure (`lib/`)
```
lib/
  main.dart                     # entry point, runApp
  app.dart                      # MaterialApp, theme wiring, app state scope, home = HomeShell
  theme/
    app_theme.dart              # light/dark Material 3 theme
  models/
    pet.dart                    # Pet model + enums/helpers
    adopter.dart                # Adopter profile model
    adoption_request.dart       # AdoptionRequest model + status enum
  data/
    pet_repository.dart         # seeded local pet catalog (dogs/cats/featured)
    dog_names.dart              # preserved dog names data (search screen)
    local_store.dart            # SharedPreferences load/save
    app_state.dart              # ChangeNotifier app state (pets, favorites, profile, requests)
  screens/
    home_shell.dart             # Scaffold + NavigationBar (Home/Pets/Favorites/Profile)
    home_screen.dart            # banner, intro, categories, featured pets
    pets_screen.dart            # listings + search/filter
    pet_detail_screen.dart      # pet profile + Adopt Now
    request_form_screen.dart    # adoption request submission
    favorites_screen.dart       # saved pets
    profile_screen.dart         # adopter registration + links to requests/admin/dog names
    my_requests_screen.dart     # request tracking
    admin_screen.dart           # admin dashboard + request management
    dog_names_screen.dart       # preserved Dog Names page with search
  widgets/
    pet_card.dart               # reusable pet card (image/name/age/breed/Adopt Now/favorite)
    pet_avatar.dart             # pet image/avatar fallback
    category_card.dart          # Dogs/Cats category card
    filter_bar.dart             # search field + filter chips
    status_chip.dart            # request/pet status chip
    empty_state.dart            # reusable empty-state message
    section_header.dart         # section titles/subtitles
```

## 5. Milestones (M1–M6)
Each milestone is a small, working, commit-ready increment. If a milestone grows, split into two commits (never pad with no-op commits).

| Milestone | What it delivers (commit-ready) | Screenshot produced | Verification |
|---|---|---|---|
| M1 — Scaffold + shell + theme | `flutter create` in `Source-Code/` (android,web), base folders, Material 3 light/dark theme, `HomeShell` with 4-tab bottom nav (Home/Pets/Favorites/Profile), placeholder screens, app runs on Chrome. | `assets/screenshots/01-home-shell.png` (home shell + nav) | `flutter analyze`, `flutter test` (default/widget test updated to pass) |
| M2 — Home banner + categories + featured pets | Home screen with friendly pet-themed banner, "Find Your Forever Friend" heading, short intro, Dogs/Cats category cards, featured pets section (image/name/age/breed) with "Adopt Now" buttons; seeded pet data. | `assets/screenshots/02-home-featured.png` (home/featured pets) | `flutter analyze`, `flutter test` (model/repository tests) |
| M3 — Pets listing/search/filter + pet profile | Pets tab with responsive listing grid, search and filters (species/size/status), pet detail screen with full profile and "Adopt Now" CTA; category taps filter Pets view. | `assets/screenshots/03-pets-listing.png` (pets listing/profile flow visible) | `flutter analyze`, `flutter test` |
| M4 — Favorites + Dog Names (preserved search) + adopter profile | Favorites toggle/persistence, Favorites tab, Dog Names screen with working search (preserved functionality) accessible from Profile/Home link, adopter registration/profile form saved locally (`shared_preferences`). | `assets/screenshots/04-profile-dognames.png` (profile or dog-names/search) | `flutter analyze`, `flutter test` (store/favorites tests) |
| M5 — Adoption request submission + tracking | "Adopt Now" opens request form (prefilled adopter info, validation), request submission persists locally, My Requests screen with status chips/timestamps/empty state; pet/request status updates. | `assets/screenshots/05-request-tracking.png` (request/tracking) | `flutter analyze`, `flutter test` (request flow tests) |
| M6 — Admin dashboard + responsive polish | Admin dashboard (summary cards + request queue approve/reject actions persisted), responsive/mobile polish, dark-mode check, final UX cleanup. | `assets/screenshots/06-admin-dashboard.png` (admin dashboard) | `flutter analyze`, `flutter test` |

### Milestone -> screenshot mapping (summary)
- M1 -> `01-home-shell.png`
- M2 -> `02-home-featured.png`
- M3 -> `03-pets-listing.png`
- M4 -> `04-profile-dognames.png`
- M5 -> `05-request-tracking.png`
- M6 -> `06-admin-dashboard.png`

## 6. Verification at each milestone
At every milestone (before screenshot/commit):
1. `cd Source-Code; flutter analyze` — must report **0 issues / no errors** (paste real output).
2. `cd Source-Code; flutter test` — must **pass** (paste real output).
3. Run app: `flutter run -d chrome --web-port=8080` and confirm the milestone feature works.
4. Capture one real Chrome screenshot to `assets/screenshots/NN-short-name.png` (next number).

Final (Step 5): repeat analyze + test, then build release APK/AAB and report sizes.

## 7. Risks / open questions
- **Flutter SDK:** installed (`Flutter 3.50.4`, Dart 3.14.4 at `C:\src\flutter`); `flutter doctor` not yet run in this session — Chrome/Android toolchain availability to be confirmed before M1/Step 5.
- **Python missing:** the commit agent's `update_changelog.py` requires Python; `python` is not currently available on PATH. Needed for mandated changelog commits (or an agreed manual fallback).
- **adb not installed:** Android device deploy unavailable; Chrome/web path is the primary target per instructions.
- **Working folder:** Flutter project will live in `24BCS046/new-application/Source-Code/` (inside the `24BCS046` git repo). Top-level `new-application/Source-Code/` prototype (`index.html`, `lib/data/dog_names.dart`) will be left untouched to preserve the existing Dog Names page/search.
- **Plan location:** this file is saved at `24BCS046/new-application/IMPLEMENTATION_PLAN.md` (template project root).
- **Scope merge:** bottom nav follows the requested Home/Pets/Favorites/Profile; original statement features (registration, request submission, request tracking, admin dashboard) are included as Profile-linked screens/flows so required functionality is preserved.
- **No real auth/backend:** adopter registration and admin dashboard are local/demo-only (offline-first). No login unless requested.
- **Images/offline:** pet images will use reliable asset/network-safe placeholders or deterministic pet avatars (no broken dependency in demo); real photo-style cards will be implemented with stable image sources/asset strategy chosen during M2.
- **Package/app id:** proposed `com.example.furryfriends` / project name `furryfriends` (confirm if you want different).
- **Commit count:** 10 checkpoints x 2 commits = 20 commits target. No no-op commits; if a milestone splits, count increases naturally.
- **Keylogger (Step 5):** Windows scripts exist under `setup/keylogger/Windows/`; `check.ps1` will be run and reported honestly (source-only/not built is expected without MSVC C++ workload).
