import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../enums/app_route.dart';
import '../../presentation/auth/providers/auth_provider.dart';
import '../../presentation/auth/pages/login_page.dart';
import '../../presentation/home/pages/main_navigation_page.dart';
import '../../../domain/entities/user_entity.dart';

part 'app_router.g.dart';

@riverpod
GoRouter goRouter(Ref ref) {
  // We use a ValueNotifier to trigger GoRouter redirects when auth state changes
  // without recreating the entire GoRouter instance.
  final authNotifier = ValueNotifier<AsyncValue<UserEntity?>>(
    const AsyncLoading(),
  );

  ref.listen(authStateProvider, (_, next) {
    authNotifier.value = next;
  });

  final router = GoRouter(
    initialLocation: AppRoute.root.path,
    refreshListenable: authNotifier,
    redirect: (context, state) {
      final authState = authNotifier.value;

      // If we are still waiting for the initial auth state, we don't redirect yet.
      // (Could also redirect to a splash screen here)
      if (authState.isLoading) {
        return null;
      }

      final isLoggedIn = authState.value != null;
      final isLoggingIn = state.matchedLocation == AppRoute.login.path;

      if (!isLoggedIn) {
        return isLoggingIn ? null : AppRoute.login.path;
      }

      if (isLoggingIn) {
        return AppRoute.root.path;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoute.login.path,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoute.root.path,
        builder: (context, state) => const MainNavigationPage(),
      ),
    ],
  );

  ref.onDispose(() {
    authNotifier.dispose();
    router.dispose();
  });

  return router;
}
