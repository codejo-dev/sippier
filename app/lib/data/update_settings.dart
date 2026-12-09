import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// Desktop: whether Sippier looks for a newer release at each start
/// (UpdateController), in `<app support>/updates.json`. On by default.
class UpdateCheckController extends Notifier<bool> {
  File get _file => File('${ref.read(appDirProvider)}/updates.json');

  @override
  bool build() {
    if (!_file.existsSync()) return true;
    try {
      final json = jsonDecode(_file.readAsStringSync()) as Map<String, dynamic>;
      return json['check'] as bool? ?? true;
    } catch (_) {
      return true;
    }
  }

  /// On looks right away; off drops an update already offered, but not one
  /// being installed.
  void set(bool check) {
    state = check;
    final tmp = File('${_file.path}.tmp');
    tmp.writeAsStringSync(jsonEncode({'check': check}));
    tmp.renameSync(_file.path);
    final updates = ref.read(updateProvider.notifier);
    if (check) {
      updates.check();
    } else {
      updates.dismiss();
    }
  }
}
