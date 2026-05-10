# Technical Specification: Hub Page (Module A)

## Feature Overview
Implement "The Hub" (Home), the primary dashboard where users monitor their status, manage their published apps, and track ongoing testing missions.

## Architecture (Clean Architecture)

### 1. Data Layer (`lib/data/`)
- **Models**:
  - `app_model.dart`: Data model for user-published apps.
  - `mission_model.dart`: Data model for assigned testing missions.
- **Repositories**:
  - `lib/data/repositories/hub_repository_impl.dart`: Implementation of missions and apps data fetching from Supabase.

### 2. Domain Layer (`lib/domain/`)
- **Entities**:
  - `app_entity.dart`: Core entity for apps.
  - `mission_entity.dart`: Core entity for missions.
- **Repositories**:
  - `lib/domain/repositories/hub_repository.dart`: Interface for fetching hub-related data.
- **Use Cases**:
  - `get_user_apps_usecase.dart`: Fetch apps owned by the user.
  - `get_ongoing_missions_usecase.dart`: Fetch active missions for the user.

### 3. Presentation Layer (`lib/presentation/home/`)
- **Pages**:
  - `hub_page.dart`: The main UI for Module A.
  - `main_navigation_page.dart`: A wrapper with `Scaffold` and `BottomNavigationBar` to host the 4 modules.
- **Widgets**:
  - `user_status_banner.dart`: Displays ACTIVE/SUSPENDED status.
  - `app_slider.dart`: PageView for horizontal app cards.
  - `mission_list.dart`: ListView for missions.
  - `death_clock_card.dart`: Individual mission card with countdown.
- **Providers**:
  - `hub_providers.dart`: Riverpod providers for missions and apps status.

## UI/UX Design (per DESIGN.md)
- **Status Banner**: High visibility banner at the top.
- **App Slider**: Custom dot indicator, PageView snaps.
- **Death Clock**: 
  - `HH:MM:SS` format (JetBrains Mono).
  - Colors: Green (#3DDC84), Amber (#FFC107), Red (#FF5252).
  - Pulse animation when < 2 hours remaining.
- **Navigation**: Material 3 BottomNavigationBar with 4 items.

## Database Integration (Supabase)
- **Tables**: `apps`, `missions`.
- **Realtime**: Use Supabase Realtime to update mission status/deadlines.

## Safety & Security
- RLS policies must be verified for `apps` and `missions` tables.
- All repository calls must handle exceptions and log errors via `AppLogger`.
