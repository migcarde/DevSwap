# Technical Specification: Login Page

## Feature Overview
Implement the Login feature for DevSwap, allowing users to authenticate via Google Sign-In using Supabase.

## Architecture (Clean Architecture)

### 1. Data Layer (`lib/data/`)
- **`lib/data/repositories/auth_repository_impl.dart`**: Implements the Supabase authentication calls using Google Sign-In. Includes try/catch error handling.
- **`lib/data/models/user_model.dart`**: Freezed data model for the user.

### 2. Domain Layer (`lib/domain/`)
- **`lib/domain/repositories/auth_repository.dart`**: Abstract interface for authentication.
- **`lib/domain/usecases/login_with_google_usecase.dart`**: Use case handling the Google login business logic.
- **`lib/domain/entities/user_entity.dart`**: Core user entity.

### 3. Presentation Layer (`lib/presentation/auth/`)
- **`lib/presentation/auth/pages/login_page.dart`**: The UI for the login screen.
  - Follows `DESIGN.md` guidelines.
  - Features the app logo/branding.
  - Features a single primary button: "Sign in with Google" (`#3DDC84`).
  - Loading state using progress indicator.
  - Error states shown via `SnackBar`.
- **`lib/presentation/auth/providers/auth_provider.dart`**: Riverpod provider to manage authentication state and inject the login use case.

## UI/UX Design
- **Background**: `#FAF9F6` (Off-white surface).
- **Primary Elements**: Button uses `#3DDC84` (Android Green).
- **Typography**: Roboto for headings/text.
- **Spacing**: 16dp horizontal padding.

## Safety & Security
- Supabase calls wrapped in try/catch.
- No hardcoded secrets (using `.env` variables injected via `--dart-define`).

## Logging System

### Overview
Implement a centralized logging system using the `logger` package to replace any standard print statements and provide structured logs for debugging and production monitoring.

### 1. Core Infrastructure (`lib/core/`)
- **`lib/core/logger/app_logger.dart`**: A utility that encapsulates the `logger` package.
  - Development mode: Detailed logs with colors and pretty print.
  - Production mode: Minimal logs (Errors only), potentially integrated with a remote crash reporting tool (future).
- **Log Levels**:
  - `debug`: For development-only information.
  - `info`: For general application flow.
  - `warning`: For non-critical issues.
  - `error`: For exceptions and critical failures.

### 2. Integration
- Replace all `print()` calls with `AppLogger` calls.
- Log repository errors in catch blocks.
- Log navigation and state changes if necessary for debugging.
