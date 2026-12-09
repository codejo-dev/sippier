import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'l10n/app_localizations.dart';
import 'providers.dart';
import 'ui/home_shell.dart';
import 'ui/terms_page.dart';
import 'ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _registerNativeLicenses();
  final dir = await getApplicationSupportDirectory();
  await dir.create(recursive: true);
  if (Platform.isMacOS) await _copyFromSandbox(dir);
  final container = ProviderContainer(
    overrides: [appDirProvider.overrideWithValue(dir.path)],
  );
  // Start the phone and log right away: on Android this engine may run in
  // the background without any UI. The phone only once the terms are
  // accepted; till then the window shows them, also if it started hidden.
  container.read(logProvider);
  if (container.read(termsAcceptedProvider)) {
    container.read(phoneProvider);
  } else {
    container.listen(termsAcceptedProvider, (_, accepted) {
      if (accepted) container.read(phoneProvider);
    });
    unawaited(container.read(platformProvider).showWindow());
  }
  runApp(
    UncontrolledProviderScope(container: container, child: const SippierApp()),
  );
}

class SippierApp extends ConsumerWidget {
  const SippierApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);
    final accepted = ref.watch(termsAcceptedProvider);
    return MaterialApp(
      title: 'Sippier',
      // English and German (lib/l10n): the one picked in the settings, else
      // the system's
      locale: language == null ? null : localeFromTag(language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: sippierTheme(Brightness.light),
      darkTheme: sippierTheme(Brightness.dark),
      home: accepted ? const HomeShell() : const TermsPage(),
    );
  }
}

/// Before it updated itself, Sippier ran in macOS's App Sandbox, which
/// kept its files in its container. Without the sandbox they're in
/// ~/Library/Application Support: copied there on the first start, so the
/// accounts, history and settings stay. The container is left as it was.
Future<void> _copyFromSandbox(Directory dir) async {
  final home = Platform.environment['HOME'];
  if (home == null || File('${dir.path}/terms.json').existsSync()) return;
  final id = dir.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
  final old = '$home/Library/Containers/$id/Data/Library/Application Support/$id';
  if (old == dir.path || !File('$old/terms.json').existsSync()) return;
  try {
    final cp = await Process.run('/bin/cp', ['-Rp', '$old/.', dir.path]);
    if (cp.exitCode != 0) debugPrint('Copying $old failed: ${cp.stderr}');
  } catch (e) {
    debugPrint('Copying $old failed: $e');
  }
}

/// Licences of the native libraries built into libsippier_core, for the
/// licences page. Dart packages register their own.
void _registerNativeLicenses() {
  final packages = {
    'baresip': 'baresip',
    'libre': 'libre',
    'libg722': 'libg722',
    'opus': 'Opus',
    'openssl': 'OpenSSL',
    // echo cancellation, linked in on desktop only (Android uses the
    // platform's)
    if (defaultTargetPlatform != TargetPlatform.android) ...{
      'webrtc-audio-processing': 'WebRTC audio processing',
      'abseil': 'Abseil',
    },
  };
  LicenseRegistry.addLicense(() async* {
    for (final MapEntry(key: file, value: name) in packages.entries) {
      yield LicenseEntryWithLineBreaks([
        name,
      ], await rootBundle.loadString('assets/licenses/$file.txt'));
    }
  });
}
