import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sippier/data/terms.dart';
import 'package:sippier/providers.dart';

void main() {
  late Directory dir;
  ProviderContainer container() {
    final c = ProviderContainer(
      overrides: [appDirProvider.overrideWithValue(dir.path)],
    );
    addTearDown(c.dispose);
    return c;
  }

  setUp(() => dir = Directory.systemTemp.createTempSync('sippier-terms'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('not accepted until the user does, then for good', () {
    expect(container().read(termsAcceptedProvider), isFalse);

    container().read(termsAcceptedProvider.notifier).accept();

    // a new start reads it back
    expect(container().read(termsAcceptedProvider), isTrue);
    final json =
        jsonDecode(File('${dir.path}/terms.json').readAsStringSync()) as Map;
    expect(json['version'], termsVersion);
    expect(DateTime.parse(json['accepted'] as String).isUtc, isTrue);
  });

  test('terms accepted in an older version are asked again', () {
    File(
      '${dir.path}/terms.json',
    ).writeAsStringSync(jsonEncode({'version': termsVersion - 1}));
    expect(container().read(termsAcceptedProvider), isFalse);
  });

  test('an unreadable file counts as not accepted', () {
    File('${dir.path}/terms.json').writeAsStringSync('{');
    expect(container().read(termsAcceptedProvider), isFalse);
  });
}
