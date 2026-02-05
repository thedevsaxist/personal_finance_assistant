# Starter Kit Supabase Version

A comprehensive Flutter starter kit integrated with Supabase, designed to jumpstart your development process. It comes pre-configured with essential libraries, architectural patterns, and utilities, potentially saving you 20% of initial setup time.

## 🚀 Key Features & Packages

This kit is built with the following core dependencies (versions as of latest release):

*   **Backend & Auth**: `supabase_flutter` (^2.12.0)
*   **State Management**: `flutter_riverpod` (^3.0.3) with `riverpod_generator`
*   **Navigation**: `go_router` (^16.2.5) & `auto_route` (^10.2.0) included
*   **Functional Programming**: `fpdart` (^1.1.1)
*   **Code Generation**: `freezed` (^3.2.3), `json_serializable`
*   **UI/UX**:
    *   `flutter_screenutil` (^5.9.3) for responsiveness
    *   `google_fonts` (^6.3.2)
    *   `delightful_toast` (^1.1.0)
    *   `flutter_easyloading` (^3.0.5)
    *   `icons_plus` (^5.0.0) & `uicons` (^1.0.1)
*   **Utilities**:
    *   `shared_preferences` (^2.5.3) for local storage
    *   `logger` (^2.6.2)
    *   `flutter_native_splash` (^2.4.7)

## 🛠️ Setup Guide

### 1. Prerequisite Checks
*   Flutter SDK: ^3.27.0
*   Dart SDK: ^3.6.0

### 2. Clone & Install
```bash
git clone https://gitlab.com/alazania/alazania_mobile_app <YOUR_APP_NAME>
cd <YOUR_APP_NAME>
flutter pub get
```

### 3. ⚠️ IMPORTANT: Rename the Project
Since this is a template, you must replace the placeholder name completely.

**Action Required:**
Perform a global "Find and Replace" in your IDE for **ALL** of the following variants to match your new project name:

1.  `starter_kit_supabase_version` → `your_app_name` (snake_case)
    *   *Found in:* `pubspec.yaml`, imports, `AndroidManifest.xml`.
2.  `StarterKitSupabaseVersion` → `YourAppName` (PascalCase)
    *   *Found in:* Main widget class names, tests.
3.  `starterKitSupabaseVersion` → `yourAppName` (camelCase)
    *   *Found in:* Variables, method names.
4.  `STARTER_KIT_SUPABASE_VERSION` → `YOUR_APP_NAME` (SCREAMING_SNAKE_CASE)
    *   *Found in:* Constants, environment configurations.
5.  `Starter Kit Supabase Version` → `Your App Name` (Title Case)
    *   *Found in:* App Titles, documentation, license.

> **Note:** This is critical to ensure `AndroidManifest.xml`, build files, Bundle IDs, and imports work correctly.

### 4. Environment Configuration
Create `.env.dev` and `.env.prod` files in the root directory.

*Example `.env.dev`:*
```properties
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
```

### 5. Run the App
This project is set up with flavors (Development & Production).

```bash
# Run Development Flavor
flutter run --flavor development -t lib/main_dev.dart

# Run Production Flavor
flutter run --flavor production -t lib/main_prod.dart
```

---

## 🏗️ Project Structure

The project follows a feature-first architecture cleanly separated into layers.

```
lib/
 ├─ src/
 │    ├─ app/
 │    │   ├─ bootstrap.dart            # App initialization logic
 │    │   ├─ main_project_file.dart    # Root widget
 │    │   ├─ router/                   # GoRouter/AutoRoute config
 │    │   ├─ theme/                    # App theme & styles
 │    │   └─ config/                   # Env & Constants
 │    ├─ core/
 │    │   ├─ error/                    # Failure classes
 │    │   ├─ network/                  # Network checkers/clients
 │    │   ├─ storage/                  # Local storage implementations
 │    │   └─ utils/                    # Helper functions
 │    ├─ features/
 │    │   ├─ auth/                     # Example Feature
 │    │   │   ├─ data/                 # Repositories & Data Sources
 │    │   │   ├─ domain/               # Entities & Abstract Repos
 │    │   │   └─ presentation/         # UI & ViewModels (Notifiers)
 │    └─ shared/
 │        ├─ widgets/                  # Reusable UI components
 │        └─ extensions/               # Dart extensions
 │
 ├─ main_prod.dart                     # Production entry point
 └─ main_dev.dart                      # Development entry point
```

## 📚 Tech Stack Summary

*   **Backend**: Supabase (Auth, Database, Realtime, Storage)
*   **State**: Riverpod (Annotation-based)
*   **Routing**: GoRouter (default) / AutoRoute
*   **Localization**: `flutter_localizations` + `intl`
*   **Assets**: `flutter_gen` for type-safe asset generation

## 🛠️ Development Tools

### Code Generation
We use `build_runner` for Riverpod, Freezed, and JSON serialization.

```bash
# Run once
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes (recommended during dev)
flutter pub run build_runner watch --delete-conflicting-outputs
```

### Assets & Splash
```bash
# Generate native splash screen
flutter pub run flutter_native_splash:create

# Generate launcher icons
flutter pub run flutter_launcher_icons
```

## 📄 License
This starter kit is open for use.
© StarterKit Supabase Version

## 👥 Contributors
- [thedevwriter](https://github.com/thedevsaxist)

## 📞 Support
For support, email [chidiebubeiroezindu@gmail.com](mailto:chidiebubeiroezindu@gmail.com).

