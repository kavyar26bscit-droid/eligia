import 'package:flutter/material.dart';

import '../../l10n/app_strings.dart';
import '../../screens/admin_dashboard_screen.dart';
import '../../state/eligia_state.dart';
import '../backend_status_sheet.dart';

/// Account profile / sign-out sheet launched from the Home AppBar avatar.
void showAccountSheet(
  BuildContext context, {
  required EligiaState state,
  required VoidCallback onSignOut,
  VoidCallback? onEditProfile,
}) {
  showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) {
      final theme = Theme.of(sheetContext);
      final scheme = theme.colorScheme;
      final user = state.currentUser;

      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: scheme.primaryContainer,
                  child: Text(
                    user?.initials ?? 'G',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user?.fullName ?? 'Guest Explorer',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        user?.email ?? 'Browsing without an account',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    user != null
                        ? Icons.verified_user_rounded
                        : Icons.info_outline_rounded,
                    color: user != null ? scheme.secondary : scheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      user != null
                          ? 'Signed in with local email & password authentication.'
                          : 'Sign in or create an account to personalize your profile.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(Icons.translate_rounded, size: 18, color: scheme.primary),
                const SizedBox(width: 8),
                Text(
                  state.strings.languageLabel,
                  style: theme.textTheme.labelLarge,
                ),
                const Spacer(),
                ChoiceChip(
                  selected: state.language == AppLanguage.en,
                  label: const Text('English'),
                  onSelected: (_) {
                    state.setLanguage(AppLanguage.en);
                    Navigator.of(sheetContext).pop();
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  selected: state.language == AppLanguage.ta,
                  label: const Text('தமிழ்'),
                  onSelected: (_) {
                    state.setLanguage(AppLanguage.ta);
                    Navigator.of(sheetContext).pop();
                  },
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (onEditProfile != null) ...[
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  onEditProfile();
                },
                icon: const Icon(Icons.person_outline_rounded),
                label: const Text('Edit Student Profile'),
              ),
              const SizedBox(height: 10),
            ],
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(sheetContext).pop();
                showBackendStatusSheet(context, state: state);
              },
              icon: const Icon(Icons.storage_rounded),
              label: const Text('Backend & Database Status'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.of(sheetContext).pop();
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => AdminDashboardScreen(state: state),
                  ),
                );
              },
              icon: const Icon(Icons.admin_panel_settings_outlined),
              label: const Text('Admin Dashboard'),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(sheetContext).pop();
                onSignOut();
              },
              icon: Icon(
                user != null ? Icons.logout_rounded : Icons.login_rounded,
              ),
              label: Text(user != null ? 'Sign Out' : 'Sign In / Register'),
            ),
          ],
        ),
      );
    },
  );
}
