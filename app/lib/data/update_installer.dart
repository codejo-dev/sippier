import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';

import 'updates.dart';

/// Installs an [Update] like scripts/install.sh and install.ps1 do: downloads
/// the build and SHA256SUMS.txt, checks the checksum and unpacks it next to
/// the app. Then a helper process waits for Sippier to quit, swaps the new
/// version in (putting the old one back if that fails) and starts it.
///
/// Files Sippier downloads itself aren't marked as downloaded, so neither
/// Gatekeeper nor SmartScreen stop the unsigned builds, as with the scripts.
class UpdateInstaller {
  UpdateInstaller(this.update, {this.onProgress});

  final Update update;

  /// The download's progress, 0 to 1.
  final void Function(double)? onProgress;

  /// Downloads, checks and unpacks the update. Returns what starts the
  /// helper, after which the app must quit.
  Future<Future<void> Function()> prepare() async {
    final tmp = await Directory.systemTemp.createTemp('sippier-update-');
    var keepTmp = false;
    try {
      final sums = File('${tmp.path}/SHA256SUMS.txt');
      await _download(update.checksumsUrl, sums);
      final zip = File('${tmp.path}/${update.asset}');
      await _download(update.assetUrl, zip, onProgress);
      final expected = expectedChecksum(
        await sums.readAsString(),
        update.asset,
      );
      final actual = (await sha256.bind(zip.openRead()).first).toString();
      if (expected == null || actual != expected) {
        throw StateError("${update.asset} doesn't match its checksum");
      }
      if (Platform.isWindows) return await _windows(zip);
      if (Platform.isMacOS) {
        final launch = await _macos(zip, tmp);
        keepTmp = true; // the helper moves the new app out and cleans up
        return launch;
      }
      throw UnsupportedError('No updates on ${Platform.operatingSystem}');
    } finally {
      if (!keepTmp) await tmp.delete(recursive: true).catchError((_) => tmp);
    }
  }

  /// %LOCALAPPDATA%\Programs\Sippier, or wherever sippier.exe is: the new
  /// version is unpacked beside it (Sippier.update), on the same drive, so
  /// the helper swaps the folders by renaming them.
  Future<Future<void> Function()> _windows(File zip) async {
    final exe = File(Platform.resolvedExecutable);
    final dir = exe.parent.path;
    final name = exe.uri.pathSegments.last;
    final staged = Directory('$dir.update');
    if (await staged.exists()) await staged.delete(recursive: true);
    await staged.create();
    final system = Platform.environment['SystemRoot'] ?? r'C:\Windows';
    // bsdtar, in Windows since 10 1803, unpacks zips
    final tar = await Process.run('$system\\System32\\tar.exe', [
      '-xf',
      zip.path,
      '-C',
      staged.path,
    ]);
    if (tar.exitCode != 0 || !File('${staged.path}\\$name').existsSync()) {
      await staged.delete(recursive: true).catchError((_) => staged);
      throw StateError("Couldn't unpack ${update.asset}: ${tar.stderr}");
    }

    String q(String s) => "'${s.replaceAll("'", "''")}'";
    final log = '${Directory.systemTemp.path}\\sippier-update.log';
    // The helper's first sign of life; Sippier quits only once it's there
    final started = File(
      '${Directory.systemTemp.path}\\sippier-update-started-$pid',
    );
    if (await started.exists()) await started.delete();
    final script =
        '''
\$ErrorActionPreference = 'Stop'
\$dir = ${q(dir)}; \$new = ${q(staged.path)}; \$old = ${q('$dir.old')}
\$exe = ${q(exe.path)}; \$log = ${q(log)}
try {
  New-Item -ItemType File -Path ${q(started.path)} -Force | Out-Null
  Wait-Process -Id $pid -Timeout 60 -ErrorAction SilentlyContinue
  Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
  if (Test-Path -LiteralPath \$old) { Remove-Item -LiteralPath \$old -Recurse -Force }
  # Files may stay locked a moment after the app ends (antivirus scans)
  for (\$i = 0; ; \$i++) {
    try { Move-Item -LiteralPath \$dir -Destination \$old; break }
    catch { if (\$i -ge 20) { throw }; Start-Sleep -Milliseconds 500 }
  }
  try { Move-Item -LiteralPath \$new -Destination \$dir }
  catch { Move-Item -LiteralPath \$old -Destination \$dir; throw }
  Remove-Item -LiteralPath \$old -Recurse -Force -ErrorAction SilentlyContinue
} catch {
  "\$(Get-Date -Format o) \$_" | Out-File -LiteralPath \$log -Append
} finally {
  Start-Process -FilePath \$exe
}
''';
    // -EncodedCommand: no script file, which the execution policy might block
    final encoded = base64.encode(
      script.codeUnits.expand((c) => [c & 0xff, c >> 8]).toList(),
    );
    return () async {
      // Through cmd's start: a detached process has no console, and Windows
      // PowerShell quits at once without one, before running anything.
      // start gives it its own (minimized, then hidden).
      await Process.start(
        '$system\\System32\\cmd.exe',
        [
          '/d',
          '/c',
          'start',
          '""',
          '/min',
          '$system\\System32\\WindowsPowerShell\\v1.0\\powershell.exe',
          '-NoProfile',
          '-NonInteractive',
          '-WindowStyle',
          'Hidden',
          '-EncodedCommand',
          encoded,
        ],
        workingDirectory: Directory.systemTemp.path,
        mode: ProcessStartMode.detached,
      );
      // Without the helper nothing would start Sippier again
      for (var i = 0; !await started.exists(); i++) {
        if (i >= 150) throw StateError("The updater didn't start");
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      await started.delete().catchError((_) => started);
    };
  }

  /// /Applications/Sippier.app, or wherever it is; its folder must be
  /// writable, as /Applications is for admins.
  Future<Future<void> Function()> _macos(File zip, Directory tmp) async {
    // .../Sippier.app/Contents/MacOS/Sippier
    final app = File(Platform.resolvedExecutable).parent.parent.parent;
    if (!app.path.endsWith('.app')) {
      throw StateError('Not in an app bundle: ${app.path}');
    }
    final probe = File('${app.parent.path}/.sippier-update-$pid');
    try {
      await probe.writeAsString('');
      await probe.delete();
    } on FileSystemException {
      throw StateError("Can't write to ${app.parent.path}");
    }
    final unpacked = '${tmp.path}/new';
    final ditto = await Process.run('/usr/bin/ditto', [
      '-x',
      '-k',
      zip.path,
      unpacked,
    ]);
    if (ditto.exitCode != 0 ||
        !Directory('$unpacked/Sippier.app').existsSync()) {
      throw StateError("Couldn't unpack ${update.asset}: ${ditto.stderr}");
    }
    await zip.delete();

    const script = r'''
pid=$1 app=$2 new=$3 old=$4 tmp=$5
i=0
while kill -0 "$pid" 2>/dev/null && [ $i -lt 300 ]; do sleep 0.2; i=$((i + 1)); done
kill -9 "$pid" 2>/dev/null
if mv "$app" "$old"; then
  if mv "$new" "$app"; then rm -rf "$tmp"; else mv "$old" "$app"; fi
fi
# In case anything set it: quarantined, the unnotarized app won't open
xattr -dr com.apple.quarantine "$app" 2>/dev/null
open "$app"
''';
    return () => Process.start(
      '/bin/sh',
      [
        '-c',
        script,
        'sippier-update',
        '$pid',
        app.path,
        '$unpacked/Sippier.app',
        '${tmp.path}/old.app',
        tmp.path,
      ],
      workingDirectory: tmp.path,
      mode: ProcessStartMode.detached,
    );
  }
}

/// [asset]'s SHA-256 in SHA256SUMS.txt (sha256sum's "<hash>  <name>" lines).
String? expectedChecksum(String sums, String asset) {
  for (final line in const LineSplitter().convert(sums)) {
    final parts = line.trim().split(RegExp(r'\s+\*?'));
    if (parts.length == 2 && parts[1] == asset) return parts[0].toLowerCase();
  }
  return null;
}

Future<void> _download(
  String url,
  File file, [
  void Function(double)? onProgress,
]) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  try {
    final request = await client.getUrl(Uri.parse(url));
    request.headers.set(
      HttpHeaders.userAgentHeader,
      'Sippier/$currentRelease',
    );
    final response = await request.close();
    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: Uri.parse(url));
    }
    final total = response.contentLength;
    var received = 0;
    final sink = file.openWrite();
    try {
      await for (final chunk in response) {
        sink.add(chunk);
        received += chunk.length;
        if (total > 0) onProgress?.call(received / total);
      }
    } finally {
      await sink.close();
    }
  } finally {
    client.close();
  }
}
