import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/plugins/builtin/auto_rename_plugin.dart';
import 'package:tapload/core/plugins/builtin/date_prefix_plugin.dart';
import 'package:tapload/core/plugins/builtin/safe_filename_plugin.dart';
import 'package:tapload/core/plugins/builtin/sidecar_cleanup_plugin.dart';
import 'package:tapload/core/plugins/builtin/smart_organizer_plugin.dart';
import 'package:tapload/core/plugins/plugin_interface.dart';

PluginDownloadEvent _event(String path, {String? title}) => PluginDownloadEvent(
  downloadId: 'd1',
  url: 'https://example.com/v',
  filePath: path,
  title: title,
  source: 'test',
);

void main() {
  late Directory dir;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    dir = Directory.systemTemp.createTempSync('tapload_plugins_');
  });
  tearDown(() => dir.deleteSync(recursive: true));

  String p(String name) => '${dir.path}${Platform.pathSeparator}$name';
  File touch(String name) => File(p(name))..writeAsStringSync(name);

  group('AutoRenamePlugin.cleanName', () {
    test('removes quality tags, ids, labels and trailing hashtags', () {
      expect(AutoRenamePlugin.cleanName('My Video [1080p60] [dQw4w9WgXcQ]'), 'My Video');
      expect(AutoRenamePlugin.cleanName('Clip (Official Video) [HD]'), 'Clip');
      expect(AutoRenamePlugin.cleanName('Title #shorts #fyp'), 'Title');
      expect(AutoRenamePlugin.cleanName('my_video_title'), 'my video title');
    });

    test('keeps legitimate 11-letter bracketed words', () {
      expect(AutoRenamePlugin.cleanName('Live (Performance)'), 'Live (Performance)');
      expect(AutoRenamePlugin.cleanName('Song [Remastered]'), 'Song [Remastered]');
      expect(AutoRenamePlugin.cleanName('Show [LiveSession]'), 'Show [LiveSession]');
    });

    test('removes a letters-only id when it is in the download URL', () {
      expect(
        AutoRenamePlugin.cleanName(
          'Show [abcdefghijk]',
          url: 'https://youtu.be/abcdefghijk',
        ),
        'Show',
      );
    });

    test('never returns an empty name', () {
      expect(AutoRenamePlugin.cleanName('[1080p]'), '[1080p]');
    });
  });

  group('AutoRenamePlugin', () {
    test('renames the file and only its own sidecars', () async {
      touch('Clip [1080p].mp4');
      touch('Clip [1080p].jpg');
      touch('Clip [1080p].en.vtt');
      touch('Clip [1080p] 2.mp4'); // unrelated file sharing the prefix

      final result = await AutoRenamePlugin().onDownloadComplete(_event(p('Clip [1080p].mp4')));

      expect(result?.newFilePath, p('Clip.mp4'));
      expect(File(p('Clip.mp4')).existsSync(), isTrue);
      expect(File(p('Clip.jpg')).existsSync(), isTrue);
      expect(File(p('Clip.en.vtt')).existsSync(), isTrue);
      expect(File(p('Clip [1080p] 2.mp4')).existsSync(), isTrue);
    });

    test('adds a counter instead of overwriting', () async {
      touch('Clip.mp4');
      touch('Clip [720p].mp4');
      final result = await AutoRenamePlugin().onDownloadComplete(_event(p('Clip [720p].mp4')));
      expect(result?.newFilePath, p('Clip (1).mp4'));
      expect(File(p('Clip.mp4')).readAsStringSync(), 'Clip.mp4');
    });
  });

  group('SafeFilenamePlugin', () {
    test('sanitizes illegal characters, reserved names and length', () {
      expect(SafeFilenamePlugin.sanitize('a<b>:c"d|e?f*'), 'a-b--c-d-e-f-');
      expect(SafeFilenamePlugin.sanitize('con'), 'con-');
      expect(SafeFilenamePlugin.sanitize('x' * 300).length, SafeFilenamePlugin.maxBaseLength);
      expect(SafeFilenamePlugin.sanitize('  name. '), 'name');
    });
  });

  group('DatePrefixPlugin', () {
    test('prefixes once', () {
      final d = DateTime(2026, 3, 7);
      expect(DatePrefixPlugin.prefixed('Title', d), '2026-03-07 Title');
      expect(DatePrefixPlugin.prefixed('2026-01-01 Title', d), '2026-01-01 Title');
    });
  });

  group('SidecarCleanupPlugin', () {
    test('deletes thumbnails and metadata, keeps subtitles and other media', () async {
      touch('v.mp4');
      touch('v.jpg');
      touch('v.info.json');
      touch('v.en.vtt');
      touch('v 2.jpg');

      await SidecarCleanupPlugin().onDownloadComplete(_event(p('v.mp4')));

      expect(File(p('v.mp4')).existsSync(), isTrue);
      expect(File(p('v.jpg')).existsSync(), isFalse);
      expect(File(p('v.info.json')).existsSync(), isFalse);
      expect(File(p('v.en.vtt')).existsSync(), isTrue);
      expect(File(p('v 2.jpg')).existsSync(), isTrue);
    });

    test('ignores an image download', () async {
      touch('photo.jpg');
      touch('photo.webp');
      await SidecarCleanupPlugin().onDownloadComplete(_event(p('photo.jpg')));
      expect(File(p('photo.webp')).existsSync(), isTrue);
    });
  });

  group('SmartOrganizerPlugin', () {
    OrganizationRule rule(String pattern, String folder, {bool regex = false}) =>
        OrganizationRule(
          id: 'r',
          name: 'r',
          pattern: pattern,
          isRegex: regex,
          targetFolder: folder,
          active: true,
        );

    Future<void> storeRules(List<OrganizationRule> rules) async {
      SharedPreferences.setMockInitialValues({
        'smart_organizer_rules': [for (final r in rules) jsonEncode(r.toJson())],
      });
    }

    test('moves into a sub-folder of the download folder, with sidecars', () async {
      await storeRules([rule('lofi', 'Musique')]);
      touch('lofi beats.mp3');
      touch('lofi beats.jpg');
      touch('lofi beats 2.jpg'); // must stay

      final result = await SmartOrganizerPlugin().onDownloadComplete(
        _event(p('lofi beats.mp3'), title: 'lofi beats'),
      );

      final target = '${dir.path}${Platform.pathSeparator}Musique${Platform.pathSeparator}';
      expect(result?.newFilePath, '${target}lofi beats.mp3');
      expect(File('${target}lofi beats.jpg').existsSync(), isTrue);
      expect(File(p('lofi beats 2.jpg')).existsSync(), isTrue);
    });

    test('does nothing when the file is already in the target folder', () async {
      await storeRules([rule('lofi', 'Musique')]);
      Directory(p('Musique')).createSync();
      final file = File('${dir.path}${Platform.pathSeparator}Musique${Platform.pathSeparator}lofi.mp3')
        ..writeAsStringSync('x');
      final result = await SmartOrganizerPlugin().organizeFile(file, title: 'lofi');
      expect(result, isNull);
      expect(file.existsSync(), isTrue);
    });

    test('an invalid regex or corrupt rule does not break other rules', () async {
      SharedPreferences.setMockInitialValues({
        'smart_organizer_rules': [
          'not json',
          jsonEncode(rule('(', 'Bad', regex: true).toJson()),
          jsonEncode(rule('clip', 'Clips').toJson()),
        ],
      });
      touch('my clip.mp4');
      final result = await SmartOrganizerPlugin().organizeFile(File(p('my clip.mp4')));
      expect(result?.newFilePath, contains('Clips'));
    });

    test('built-in pattern check uses the same folders as the presets', () {
      expect(SmartOrganizerPlugin.guessCategory('Show S02E05 final'), 'Séries');
      expect(SmartOrganizerPlugin.guessCategory('Artist - Song (Official Video)'), 'Musique');
      expect(SmartOrganizerPlugin.guessCategory('Flutter tutorial for beginners'), 'Tutoriels');
      expect(SmartOrganizerPlugin.guessCategory('Holiday vlog'), isNull);
    });
  });
}
