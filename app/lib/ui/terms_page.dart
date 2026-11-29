import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';
import '../providers.dart';

const _licence = 'https://github.com/codejo-dev/sippier/blob/main/LICENSE';

/// The terms to accept before anything else (terms.dart): the disclaimer
/// from the About page and the licence. Quitting ends the app, which then
/// hasn't started the phone.
class TermsPage extends ConsumerWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final platform = ref.read(platformProvider);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(24),
              children: [
                Text('Sippier', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 16),
                Text(l.termsTitle, style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(l.termsIntro),
                const SizedBox(height: 16),
                Text(
                  l.aboutDisclaimerText,
                  style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: () => platform.openUrl(_licence),
                    icon: const Icon(Icons.open_in_new),
                    label: Text(l.termsReadLicence),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    TextButton(
                      onPressed: platform.quit,
                      child: Text(l.termsQuit),
                    ),
                    FilledButton(
                      onPressed: ref
                          .read(termsAcceptedProvider.notifier)
                          .accept,
                      child: Text(l.termsAccept),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
