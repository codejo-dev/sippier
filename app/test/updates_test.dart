import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sippier/data/update_installer.dart';
import 'package:sippier/data/updates.dart';
import 'package:sippier/providers.dart';

ReleaseVersion v(String tag) => ReleaseVersion.tryParse(tag)!;

Map<String, dynamic> release(
  String tag, {
  bool prerelease = false,
  bool draft = false,
  List<String> assets = const ['Sippier-macos.zip', 'SHA256SUMS.txt'],
}) => {
  'tag_name': tag,
  'prerelease': prerelease,
  'draft': draft,
  'html_url': 'https://github.com/codejo-dev/sippier/releases/tag/$tag',
  'assets': [
    for (final a in assets)
      {'name': a, 'browser_download_url': 'https://example.test/$tag/$a'},
  ],
};

void main() {
  group('ReleaseVersion', () {
    test('parses tags', () {
      expect(v('v1.2.3'), const ReleaseVersion(1, 2, 3));
      expect(v('v0.2.0-beta.1').suffix, 'beta.1');
      expect(v('v0.2.0-beta.1').isPrerelease, isTrue);
      expect(ReleaseVersion.tryParse(''), isNull);
      expect(ReleaseVersion.tryParse('v1.2'), isNull);
      expect(ReleaseVersion.tryParse('nightly'), isNull);
    });

    test('orders like semantic versioning', () {
      final ordered = [
        'v0.1.0-beta.2',
        'v0.1.0-beta.10',
        'v0.1.0',
        'v0.1.1-alpha',
        'v0.1.1-beta',
        'v0.1.1',
        'v0.10.0',
        'v1.0.0',
      ].map(v).toList();
      for (var i = 0; i < ordered.length - 1; i++) {
        expect(ordered[i + 1] > ordered[i], isTrue, reason: '${ordered[i]}');
        expect(ordered[i] > ordered[i + 1], isFalse);
      }
      expect(v('v1.0.0').compareTo(v('1.0.0')), 0);
    });
  });

  group('newestUpdate', () {
    const asset = 'Sippier-macos.zip';

    test('the newest newer release with the build', () {
      final update = newestUpdate(
        [
          release('v0.3.0', assets: ['SHA256SUMS.txt']), // no macOS build
          release('v0.2.1'),
          release('v0.2.0'),
          release('v0.1.0'),
        ],
        v('v0.2.0'),
        asset,
      )!;
      expect(update.tag, 'v0.2.1');
      expect(update.assetUrl, 'https://example.test/v0.2.1/$asset');
      expect(update.checksumsUrl, 'https://example.test/v0.2.1/SHA256SUMS.txt');
    });

    test('none when up to date', () {
      expect(
        newestUpdate([release('v0.2.0'), release('v0.1.0')], v('v0.2.0'), asset),
        isNull,
      );
    });

    test('pre-releases only for pre-release installs', () {
      final releases = [
        release('v0.3.0-beta.2', prerelease: true),
        release('v0.2.1'),
      ];
      expect(newestUpdate(releases, v('v0.2.0'), asset)!.tag, 'v0.2.1');
      expect(
        newestUpdate(releases, v('v0.2.0-beta.1'), asset)!.tag,
        'v0.3.0-beta.2',
      );
      // a pre-release install moves on to the release
      expect(
        newestUpdate([release('v0.3.0')], v('v0.3.0-beta.2'), asset)!.tag,
        'v0.3.0',
      );
    });

    test('skips drafts and other tags', () {
      expect(
        newestUpdate(
          [release('v9.0.0', draft: true), release('latest')],
          v('v0.1.0'),
          asset,
        ),
        isNull,
      );
    });
  });

  test('expectedChecksum reads sha256sum output', () {
    const sums =
        'ABC123  Sippier-macos.zip\n'
        'def456 *Sippier-windows-x64.zip\n';
    expect(expectedChecksum(sums, 'Sippier-macos.zip'), 'abc123');
    expect(expectedChecksum(sums, 'Sippier-windows-x64.zip'), 'def456');
    expect(expectedChecksum(sums, 'Sippier-android-arm64.apk'), isNull);
  });

  test('update checks are on by default, and turning them off stays', () async {
    final dir = await Directory.systemTemp.createTemp('sippier_updates');
    addTearDown(() => dir.delete(recursive: true));
    ProviderContainer start() {
      final c = ProviderContainer(
        overrides: [appDirProvider.overrideWithValue(dir.path)],
      );
      addTearDown(c.dispose);
      return c;
    }

    final app = start();
    expect(app.read(updateCheckProvider), isTrue);
    app.read(updateCheckProvider.notifier).set(false);
    expect(app.read(updateCheckProvider), isFalse);
    expect(app.read(updateProvider), isA<NoUpdate>());

    // after a restart
    final restarted = start();
    expect(restarted.read(updateCheckProvider), isFalse);
    restarted.read(updateCheckProvider.notifier).set(true);
    expect(start().read(updateCheckProvider), isTrue);
  });
}
