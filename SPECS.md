# SPECS.md — DevSwap Project Specification

## Project Overview
- **Name:** DevSwap
- **Type:** Mobile App (Flutter, Android-first)
- **Stage:** Prototype → MVP
- **Purpose:** Reciprocal Android testing community to fulfill
  Google Play's "20 testers / 14 days" requirement for new
  developer accounts.

## Tech Stack
- **Language:** Dart 3.x (null-safety enabled)
- **Framework:** Flutter 3.x with Material 3
- **State Management:** Riverpod (flutter_riverpod + riverpod_generator)
- **Backend:** Supabase (PostgreSQL + Auth + Edge Functions + Realtime)
- **Push Notifications:** Firebase Cloud Messaging (FCM)
- **Deep Linking:** app_links package
- **Image Handling:** image_picker + flutter_image_compress
- **Architecture:** Clean Architecture (data → domain → presentation)
- **Package Manager:** pub (pubspec.yaml)
- **Testing:** flutter_test (unit), integration_test (E2E)

## Core Logic

### 1:3 Reciprocity Ratio
- Users must test 3 apps from other developers to keep their
  status as ACTIVE.
- Status transitions: ACTIVE → SUSPENDED (auto, 48h no activity)
- SUSPENDED users' apps become invisible in the Marketplace.
- Recovery: complete pending missions to reactivate.

### Verification (Safe-Tap)
- Daily push notification via FCM.
- Deep link: devswap://verify/{app_id}
- User taps → app logs verification to Supabase → redirects
  to Play Store listing.
- Supabase Edge Function validates the timestamp + device.

### 48-Hour Executioner
- Supabase cron job (pg_cron) runs every hour.
- Suspends users with no interaction for 48h.
- Sends warning notification at 24h mark.

### UI Death Clock
- 24-hour countdown on each mission card.
- Visual states: Green (safe), Amber (<6h), Red (<2h).
- Animated via TweenAnimationBuilder.

## UI Modules (Bottom Navigation)

### Module A: The Hub (Home)
- User status banner (ACTIVE/SUSPENDED)
- Published apps horizontal slider (PageView)
- Ongoing missions list with Death Clocks

### Module B: The Marketplace
- Scrollable list of available apps to join
- Join button → bottom sheet: Google Group link + proof upload
- Filter by API level, app category

### Module C: Published Apps
- User's own apps with tester count (X/20)
- Days remaining in testing period
- "Register New App" FAB

### Module D: Inbox
- Peer-testing invitations
- Message detail with report functionality
- Unread indicators

## UI Components
- **FAB:** Opens "Add App" form (app name, package name,
  store URL, Google Group URL)
- **Mission Cards:** App name, 24h countdown, status badge
- **Marketplace Cards:** Join button, API level, APK size
- **Published App Cards:** App name, tester count, days left
- **Inbox Cards:** Sender avatar, app name, timestamp, actions

## Database Schema (Supabase)

### users
- id, email, display_name, status (active/suspended),
  last_interaction_at, created_at

### apps
- id, owner_id (FK users), name, package_name, store_url,
  group_url, tester_count, testing_start_date, created_at

### missions
- id, user_id (FK users), app_id (FK apps), status
  (pending/completed), assigned_at, completed_at, deadline_at

### verifications
- id, mission_id (FK missions), verified_at, device_info

### messages
- id, from_user_id, to_user_id, app_id, content, read,
  created_at

## Safety Guardrails
- Never write to Supabase without explicit user confirmation
- Never hardcode Supabase keys — use .env + --dart-define
- Never deploy to any environment without approval
- Validate all user input with form validators
- All Supabase calls wrapped in try/catch
- RLS (Row Level Security) enabled on all tables

## Git Conventions
- Conventional commits: feat:, fix:, docs:, refactor:, test:
- Branch naming: feature/, fix/, chore/
- PR titles under 72 characters
- Keep PRs under 400 lines of diff