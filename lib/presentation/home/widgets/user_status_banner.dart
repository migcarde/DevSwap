import 'package:flutter/material.dart';
import '../../../core/enums/user_status.dart';
import '../../../l10n/app_localizations.dart';

class UserStatusBanner extends StatelessWidget {
  final UserStatus status;

  const UserStatusBanner({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isActive = status == UserStatus.active;
    final backgroundColor = isActive 
        ? const Color(0xFF3DDC84).withValues(alpha: 0.1)
        : theme.colorScheme.errorContainer;
    final textColor = isActive 
        ? const Color(0xFF073042)
        : theme.colorScheme.onErrorContainer;
    final borderColor = isActive 
        ? const Color(0xFF3DDC84)
        : theme.colorScheme.error;

    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(
            isActive ? Icons.check_circle_outline : Icons.warning_amber_rounded,
            color: textColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.accountStatus(status.value),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  isActive 
                      ? l10n.activeStatusMsg
                      : l10n.suspendedStatusMsg,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: textColor.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
