import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/enums/user_status.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/hub_providers.dart';
import '../widgets/app_slider.dart';
import '../widgets/death_clock_card.dart';
import '../widgets/user_status_banner.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final authState = ref.watch(authStateProvider);
    final appsAsync = ref.watch(userAppsProvider);
    final missionsAsync = ref.watch(ongoingMissionsProvider);

    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.hubTitle),
        actions: [
          authState.when(
            data: (user) => user?.photoUrl != null
                ? Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage(user!.photoUrl!),
                    ),
                  )
                : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (error, stack) => const SizedBox.shrink(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(userAppsProvider);
          ref.invalidate(ongoingMissionsProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Status
              authState.when(
                data: (user) => UserStatusBanner(status: user?.status ?? UserStatus.unknown),
                loading: () => const SizedBox.shrink(),
                error: (error, stack) => const SizedBox.shrink(),
              ),

              // Published Apps Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.publishedApps,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to Module C
                      },
                      child: Text(l10n.viewAll),
                    ),
                  ],
                ),
              ),
              appsAsync.when(
                data: (apps) => apps.isEmpty
                    ? _EmptyState(
                        icon: Icons.add_to_home_screen,
                        message: l10n.noAppsRegistered,
                        actionText: l10n.registerApp,
                        onAction: () {},
                      )
                    : AppSlider(apps: apps),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, stack) => Center(child: Text('Error: $e')),
              ),

              const SizedBox(height: 24),

              // Ongoing Missions Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  l10n.ongoingMissions,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              missionsAsync.when(
                data: (missions) => missions.isEmpty
                    ? _EmptyState(
                        icon: Icons.assignment_outlined,
                        message: l10n.noActiveMissions,
                        actionText: l10n.findApps,
                        onAction: () {},
                      )
                    : Column(
                        children: missions
                            .map((m) => DeathClockCard(mission: m))
                            .toList(),
                      ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, stack) => Center(child: Text('Error: $e')),
              ),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String actionText;
  final VoidCallback onAction;

  const _EmptyState({
    required this.icon,
    required this.message,
    required this.actionText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              message,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onAction,
              child: Text(actionText),
            ),
          ],
        ),
      ),
    );
  }
}
