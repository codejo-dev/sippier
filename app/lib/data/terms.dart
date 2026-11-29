import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// The terms (the disclaimer, aboutDisclaimerText) in their current form.
/// Raise it when what they say changes, so everyone accepts them again.
const termsVersion = 1;

/// Whether the user accepted the current terms, in
/// `<app support>/terms.json` with the version and when. Until then the
/// app shows only the terms (TermsPage) and the phone doesn't start.
class TermsController extends Notifier<bool> {
  File get _file => File('${ref.read(appDirProvider)}/terms.json');

  @override
  bool build() {
    try {
      final json = jsonDecode(_file.readAsStringSync()) as Map<String, dynamic>;
      return (json['version'] as int? ?? 0) >= termsVersion;
    } catch (_) {
      return false;
    }
  }

  void accept() {
    final tmp = File('${_file.path}.tmp');
    tmp.writeAsStringSync(
      jsonEncode({
        'version': termsVersion,
        'accepted': DateTime.now().toUtc().toIso8601String(),
      }),
    );
    tmp.renameSync(_file.path);
    state = true;
  }
}
