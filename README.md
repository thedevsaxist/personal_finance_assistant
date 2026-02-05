# Personal Finance Assistant

A comprehensive personal finance application built with Flutter and Supabase. This app helps users manage their finances in a beautiful, responsive interface.

## 🚀 Key Features

*   **Personal Finance Management**: Track expenses and manage your budget.

*   **Secure Authentication**: Robust authentication system using Supabase (Email/Password, Social Auth).
*   **Responsive Design**: Built with `flutter_screenutil` to look great on all device sizes.
*   **Offline First**: Uses local storage (`shared_preferences`, `hive`) to ensure data is accessible even without an internet connection.

## 🛠️ Tech Stack

This project leverages a modern Flutter tech stack:

*   **Backend & Auth**: `supabase_flutter` (^2.12.0)
*   **State Management**: `flutter_riverpod` (^3.0.3) with `riverpod_generator`
*   **Navigation**: `go_router` (^16.2.5) & `auto_route` (^10.2.0)
*   **Functional Programming**: `fpdart` (^1.1.1)
*   **Code Generation**: `freezed` (^3.2.3), `json_serializable`
*   **UI/UX**: `flutter_screenutil`, `google_fonts`, `delightful_toast`, `flutter_easyloading`

## ⚙️ Setup & Installation

### 1. Prerequisites
*   Flutter SDK: ^3.27.0
*   Dart SDK: ^3.6.0

### 2. Environment Configuration
Create `.env.dev` and `.env.prod` files in the root directory to configure the Supabase connection.

**Example `.env.dev`:**
```properties
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
```

### 3. Run the App
This project is configured with flavors for Development and Production environments.

```bash
# Run Development Flavor
flutter run --flavor development -t lib/main_dev.dart

# Run Production Flavor
flutter run --flavor production -t lib/main_prod.dart
```

## 🏗️ Project Structure

The project follows a feature-first architecture/Clean Architecture:

```
lib/
 ├─ src/
 │    ├─ app/                  # App initialization, routing, theme, config
 │    ├─ core/                 # Shared utilities, error handling, network, storage
 │    ├─ features/             # Feature-based modules (Auth, Home, Transactions, etc.)
 │    │   ├─ data/             # Repositories & Data Sources
 │    │   ├─ domain/           # Entities & Usecases
 │    │   └─ presentation/     # UI & State Logic (Providers)
 │    └─ shared/               # Shared widgets and extensions
 ├─ main_prod.dart             # Production entry point
 └─ main_dev.dart              # Development entry point
```

## 🛠️ Development

### Code Generation
We use `build_runner` for generating code for Riverpod, Freezed, and JSON serialization.

```bash
# Run one-time build
flutter pub run build_runner build --delete-conflicting-outputs

# Watch for changes
flutter pub run build_runner watch --delete-conflicting-outputs
```

## 📚 License
This project is proprietary and confidential.
© Personal Finance Assistant

## 📞 Support
For support or inquiries, email [chidiebubeiroezindu@gmail.com](mailto:chidiebubeiroezindu@gmail.com).
