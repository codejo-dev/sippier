import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';
import 'update_installer.dart';

const _repo = 'codejo-dev/sippier';

/// The tag this build was released as ("v0.2.0-beta.1"), passed by the
/// release workflow. Empty in local builds, which don't look for updates.
const currentRelease = String.fromEnvironment('SIPPIER_RELEASE');

/// A release tag's version: v1.2.3, or v1.2.3-beta.1 for a pre-release.
@immutable
class ReleaseVersion implements Comparable<ReleaseVersion> {
  const ReleaseVersion(this.major, this.minor, this.patch, [this.suffix]);

  final int major, minor, patch;

  /// "beta.1" in v1.2.3-beta.1, else null.
  final String? suffix;

  bool get isPrerelease => suffix != null;

  static final _pattern = RegExp(
    r'^v?(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?$',
  );

  /// Null if [tag] isn't v<major>.<minor>.<patch>[-<suffix>].
  static ReleaseVersion? tryParse(String tag) {
    final m = _pattern.firstMatch(tag.trim());
    if (m == null) return null;
    return ReleaseVersion(
      int.parse(m[1]!),
      int.parse(m[2]!),
      int.parse(m[3]!),
      m[4],
    );
  }

  /// Semantic versioning's order: 1.2.3-beta.2 < 1.2.3-beta.10 < 1.2.3.
  @override
  int compareTo(ReleaseVersion other) {
    for (final (a, b) in [
      (major, other.major),
      (minor, other.minor),
      (patch, other.patch),
    ]) {
      if (a != b) return a.compareTo(b);
    }
    if (suffix == other.suffix) return 0;
    if (suffix == null) return 1;
    if (other.suffix == null) return -1;
    final a = suffix!.split('.'), b = other.suffix!.split('.');
    for (var i = 0; i < a.length && i < b.length; i++) {
      final x = int.tryParse(a[i]), y = int.tryParse(b[i]);
      // Numbers by value, and before words
      final c = x != null && y != null
          ? x.compareTo(y)
          : x != null
          ? -1
          : y != null
          ? 1
          : a[i].compareTo(b[i]);
      if (c != 0) return c;
    }
    return a.length.compareTo(b.length);
  }

  bool operator >(ReleaseVersion other) => compareTo(other) > 0;

  @override
  bool operator ==(Object other) =>
      other is ReleaseVersion && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(major, minor, patch, suffix);

  @override
  String toString() =>
      '$major.$minor.$patch${suffix == null ? '' : '-$suffix'}';
}

/// A GitHub release with this platform's build.
@immutable
class Update {
  const Update({
    required this.tag,
    required this.version,
    required this.url,
    required this.asset,
    required this.assetUrl,
    required this.checksumsUrl,
  });

  final String tag;
  final ReleaseVersion version;

  /// The release's page.
  final String url;

  /// The build's file name ("Sippier-windows-x64.zip") and download URL.
  final String asset;
  final String assetUrl;

  /// SHA256SUMS.txt, which has the build's checksum.
  final String checksumsUrl;
}

/// This platform's build in a release, or null where Sippier doesn't update
/// itself.
String? platformAsset() {
  if (Platform.isMacOS) return 'Sippier-macos.zip';
  if (Platform.isWindows) {
    // The build that's running: an x64 one emulated on Arm stays x64
    return switch (Abi.current()) {
      Abi.windowsArm64 => 'Sippier-windows-arm64.zip',
      Abi.windowsX64 => 'Sippier-windows-x64.zip',
      _ => null,
    };
  }
  return null;
}

/// The newest of GitHub's [releases] (the API's JSON) that is newer than
/// [current] and has [asset], or null. Pre-releases count only when
/// [current] is one too: whoever installed a release keeps to releases.
Update? newestUpdate(
  List<dynamic> releases,
  ReleaseVersion current,
  String asset,
) {
  Update? best;
  for (final r in releases.cast<Map<String, dynamic>>()) {
    if (r['draft'] == true) continue;
    final tag = r['tag_name'] as String? ?? '';
    final version = ReleaseVersion.tryParse(tag);
    if (version == null || !(version > current)) continue;
    if (version.isPrerelease && !current.isPrerelease) continue;
    if (best != null && !(version > best.version)) continue;
    String? url(String name) {
      for (final a in (r['assets'] as List? ?? const [])) {
        if (a is Map && a['name'] == name) {
          return a['browser_download_url'] as String?;
        }
      }
      return null;
    }

    final assetUrl = url(asset), checksumsUrl = url('SHA256SUMS.txt');
    if (assetUrl == null || checksumsUrl == null) continue;
    best = Update(
      tag: tag,
      version: version,
      url: r['html_url'] as String? ?? 'https://github.com/$_repo/releases',
      asset: asset,
      assetUrl: assetUrl,
      checksumsUrl: checksumsUrl,
    );
  }
  return best;
}

sealed class UpdateState {
  const UpdateState();
}

/// Nothing to show: no update, not checked yet, or put off till next start.
class NoUpdate extends UpdateState {
  const NoUpdate();
}

class UpdateAvailable extends UpdateState {
  const UpdateAvailable(this.update);
  final Update update;
}

/// Downloading [update]; [progress] from 0 to 1, null while unknown. Sippier
/// quits once it's ready to install.
class UpdateInstalling extends UpdateState {
  const UpdateInstalling(this.update, [this.progress]);
  final Update update;
  final double? progress;
}

class UpdateFailed extends UpdateState {
  const UpdateFailed(this.update, this.error);
  final Update update;
  final Object error;
}

/// Desktop: looks for a newer release on GitHub once per start, and installs
/// it when the user agrees (UpdateInstaller). Release builds only: local
/// ones have no [currentRelease]. Not when the user turned it off in the
/// settings (updateCheckProvider); turning it on looks right away.
class UpdateController extends Notifier<UpdateState> {
  bool _checked = false;

  @override
  UpdateState build() => const NoUpdate();

  Future<void> check() async {
    if (_checked || !ref.read(updateCheckProvider)) return;
    _checked = true;
    final current = ReleaseVersion.tryParse(currentRelease);
    final asset = platformAsset();
    if (current == null || asset == null) return;
    try {
      final releases = await _getJson(
        Uri.https('api.github.com', '/repos/$_repo/releases', {
          'per_page': '30',
        }),
      );
      final update = newestUpdate(releases as List, current, asset);
      // turned off while GitHub answered
      if (update != null && ref.read(updateCheckProvider)) {
        state = UpdateAvailable(update);
      }
    } catch (e) {
      // Offline, or GitHub's rate limit: next start
      debugPrint('Update check failed: $e');
    }
  }

  void later() => state = const NoUpdate();

  /// Update checks turned off: drops an update offered, not one installing.
  void dismiss() {
    if (state is! UpdateInstalling) state = const NoUpdate();
  }

  /// Downloads and checks the update, then quits; a helper process puts the
  /// new version in place and starts it.
  Future<void> install() async {
    final update = switch (state) {
      UpdateAvailable(update: final u) || UpdateFailed(update: final u) => u,
      _ => null,
    };
    if (update == null) return;
    state = UpdateInstalling(update);
    final Future<void> Function() launch;
    try {
      launch = await UpdateInstaller(
        update,
        onProgress: (p) {
          // In steps of a percent, not for every chunk
          final shown = switch (state) {
            UpdateInstalling(:final progress) => progress,
            _ => null,
          };
          if (shown == null || p - shown >= 0.01 || p == 1) {
            state = UpdateInstalling(update, p);
          }
        },
      ).prepare();
      // A call that came in meanwhile ends first
      await _noCalls();
      await launch();
    } catch (e) {
      debugPrint('Update failed: $e');
      state = UpdateFailed(update, e);
      return;
    }
    // Like the tray's and menu bar's Quit: the app's exit request shuts the
    // core down first
    await ref.read(platformProvider).quit();
  }

  Future<void> _noCalls() {
    final done = Completer<void>();
    final sub = ref.listen(
      phoneProvider.select((s) => s.calls.isEmpty),
      (_, idle) {
        if (idle && !done.isCompleted) done.complete();
      },
      fireImmediately: true,
    );
    return done.future.whenComplete(sub.close);
  }
}

Future<Object?> _getJson(Uri uri) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  try {
    final request = await client.getUrl(uri);
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/vnd.github+json')
      ..set(HttpHeaders.userAgentHeader, 'Sippier/$currentRelease');
    final response = await request.close().timeout(
      const Duration(seconds: 30),
    );
    final body = await response.transform(utf8.decoder).join();
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: uri);
    }
    return jsonDecode(body);
  } finally {
    client.close();
  }
}
