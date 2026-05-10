// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World!';

  @override
  String get devSwapTitle => 'DevSwap';

  @override
  String get devSwapSubtitle => 'Reciprocal Android Beta Testing';

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get navHub => 'Hub';

  @override
  String get navMarket => 'Market';

  @override
  String get navApps => 'Apps';

  @override
  String get navInbox => 'Inbox';

  @override
  String get hubTitle => 'DevSwap Hub';

  @override
  String get publishedApps => 'Your Published Apps';

  @override
  String get viewAll => 'View All';

  @override
  String get noAppsRegistered => 'No apps registered yet.';

  @override
  String get registerApp => 'Register App';

  @override
  String get ongoingMissions => 'Ongoing Missions';

  @override
  String get noActiveMissions => 'No active missions.';

  @override
  String get findApps => 'Find Apps';

  @override
  String accountStatus(String status) {
    return 'Account Status: $status';
  }

  @override
  String get activeStatusMsg => 'Keep testing apps to maintain status.';

  @override
  String get suspendedStatusMsg => 'Suspended due to inactivity. Test 3 apps to recover.';

  @override
  String deadline(String time) {
    return 'Deadline: $time';
  }

  @override
  String testersCount(int count) {
    return '$count/20 Testers';
  }

  @override
  String daysLeft(int count) {
    return '$count days left';
  }

  @override
  String get critical => 'CRITICAL';

  @override
  String get ongoing => 'ONGOING';
}
