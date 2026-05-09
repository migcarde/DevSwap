import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:dev_swap/l10n/app_localizations.dart';
import 'package:dev_swap/core/router/app_router.dart';
import 'package:dev_swap/core/logger/app_logger.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppLogger.i('Application starting...');

  try {
    // Initialize Firebase
    AppLogger.d('Initializing Firebase...');
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    AppLogger.d('Firebase initialized successfully');

    // Initialize Supabase
    const supabaseUrl = String.fromEnvironment('SUPABASE_URL', defaultValue: '');
    const supabaseAnonKey = String.fromEnvironment(
      'SUPABASE_ANON_KEY',
      defaultValue: '',
    );

    if (supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty) {
      AppLogger.d('Initializing Supabase...');
      await Supabase.initialize(url: supabaseUrl, anonKey: supabaseAnonKey);
      AppLogger.d('Supabase initialized successfully');
    } else {
      AppLogger.w('Supabase credentials missing in environment variables');
    }

    AppLogger.i('App initialization complete');
    runApp(const ProviderScope(child: MainApp()));
  } catch (e, stackTrace) {
    AppLogger.e('Critical error during application startup', e, stackTrace);
  }
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
