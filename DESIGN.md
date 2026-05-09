# DESIGN.md — DevSwap Flutter Design System

## 1. Visual Identity
- **Primary Color:** #3DDC84 (Android Green)
- **Secondary Color:** #073042 (Navy Blue)
- **Tertiary Color:** #FF5252 (Alert Red)
- **Background:** #FAF9F6 (Off-white surface)
- **Typography:**
  - Headings: Roboto (Flutter default)
  - Technical Data: JetBrains Mono (monospace)
- **Border Radius:** 12dp (cards), 8dp (buttons, inputs)
- **Elevation:** 1dp (cards), 0dp (bottom nav)

## 2. Flutter ThemeData

```dart
ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: Color(0xFF3DDC84),
    primary: Color(0xFF3DDC84),
    secondary: Color(0xFF073042),
    tertiary: Color(0xFFFF5252),
    onPrimary: Colors.black,
    surface: Color(0xFFFAF9F6),
    onSurface: Color(0xFF1C1B1F),
  ),
  textTheme: TextTheme(
    displayMedium: TextStyle(
      fontFamily: 'Roboto',
      fontWeight: FontWeight.bold,
    ),
    bodyMedium: TextStyle(fontFamily: 'Roboto'),
    labelSmall: TextStyle(fontFamily: 'JetBrainsMono'),
  ),
  cardTheme: CardTheme(
    elevation: 1,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  navigationBarTheme: NavigationBarThemeData(
    indicatorShape: StadiumBorder(),
    height: 64,
  ),
);
```

## 3. Custom Widget Specifications

### DeathClockCard
- Uses TweenAnimationBuilder for 24h countdown.
- State-based colors:
  - Green #3DDC84 → Safe (>6h remaining)
  - Amber #FFC107 → Warning (<6h remaining)
  - Red #FF5252 → Critical (<2h remaining)
- Timer format: HH:MM:SS (monospace font)
- Card has subtle pulse animation when <2h.

### MissionList
- ListView.builder with item extent for performance.
- Pull-to-refresh via RefreshIndicator.
- Empty state: centered icon + "No missions" text.

### AppSlider
- PageView with custom dot indicator.
- Each card shows: app icon, name, tester count.
- Snap physics with PageScrollPhysics.

### MarketplaceCard
- Displays: app name, developer, API level, APK size.
- "Join Mission" button → bottom sheet dialog.
- Bottom sheet: Google Group URL + screenshot upload.

### InboxCard
- Leading: avatar or initials circle.
- Title: sender name. Subtitle: app name.
- Trailing: timestamp + unread dot indicator.

## 4. Navigation
- BottomNavigationBar with 4 items:
  Hub | Marketplace | Apps | Inbox
- Material 3 pill-shaped active indicator.
- Icons: grid_view | storefront | layers | inbox

## 5. Interaction Patterns
- Deep links via app_links: devswap://verify/{appId}
- Image upload: image_picker → flutter_image_compress
  (70% JPEG) → Supabase Storage.
- All form inputs use TextFormField with validators.
- Loading states: Shimmer effect on cards.
- Error states: SnackBar with retry action.

## 6. Spacing System
- Base unit: 4dp
- Content padding: 16dp horizontal, 12dp vertical
- Card internal padding: 16dp
- Section spacing: 24dp
- Between cards in list: 8dp