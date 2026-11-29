import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:path/path.dart' as p;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TikTokVideoCacheService service;
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('tiktok_cache_test_');
    service = TikTokVideoCacheService(cacheDirectory: tempDir);
  });

  tearDown(() async {
    service.dispose();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('getVideoState returns idle by default', () {
    final state = service.getVideoState('123456');
    expect(state.status, equals(TikTokVideoStatus.idle));
    expect(state.videoId, equals('123456'));
    expect(state.localPath, isNull);
    expect(state.isReady, isFalse);
  });

  test(
    'getCachedVideoPath returns valid path when file exists and is valid size',
    () async {
      final cacheDir = await service.getCacheDirectory();
      final testFile = File(p.join(cacheDir.path, 'test_vid_99.mp4'));
      // Write > 1000 bytes
      await testFile.writeAsBytes(List.filled(2048, 42));

      final cachedPath = await service.getCachedVideoPath('test_vid_99');
      expect(cachedPath, isNotNull);
      expect(cachedPath, equals(testFile.path));

      final state = service.getVideoState('test_vid_99');
      expect(state.isReady, isTrue);
      expect(state.localPath, equals(testFile.path));

      // Cleanup
      if (await testFile.exists()) await testFile.delete();
    },
  );

  test('getCachedVideoPath detects unavailable marker file', () async {
    final cacheDir = await service.getCacheDirectory();
    final unavailFile = File(
      p.join(cacheDir.path, 'deleted_vid_1.unavailable'),
    );
    await unavailFile.writeAsString(
      'confirmed_tiktok_unavailable_v1:404 Not Found',
    );

    final cachedPath = await service.getCachedVideoPath('deleted_vid_1');
    expect(cachedPath, isNull);

    final state = service.getVideoState('deleted_vid_1');
    expect(state.isUnavailable, isTrue);

    // Cleanup
    if (await unavailFile.exists()) await unavailFile.delete();
  });

  test('preloadAround prioritizes active and lookahead items without error', () {
    final items = List.generate(
      10,
      (i) => TikTokArchiveItem(
        id: 'vid_$i',
        url: 'https://www.tiktok.com/@/video/vid_$i',
        date: DateTime.now(),
        isFavorite: true,
        isLiked: false,
      ),
    );

    // Should schedule vid_2 as priority 0, and vid_3, vid_4, vid_5 as lookahead
    service.preloadAround(items, 2, lookAhead: 3);

    final state2 = service.getVideoState('vid_2');
    expect(state2.videoId, equals('vid_2'));
  });

  test('unavailableIds includes detected unavailable videos', () async {
    final cacheDir = await service.getCacheDirectory();
    final unavailFile = File(p.join(cacheDir.path, 'deleted_99.unavailable'));
    await unavailFile.writeAsString(
      'confirmed_tiktok_unavailable_v1:404 Not Found',
    );

    await service.getCachedVideoPath('deleted_99');
    expect(service.unavailableIds.contains('deleted_99'), isTrue);

    // Subsequent call to getVideoState immediately reflects unavailable
    final state = service.getVideoState('deleted_99');
    expect(state.isUnavailable, isTrue);

    // Cleanup
    if (await unavailFile.exists()) await unavailFile.delete();
  });

  test(
    'legacy unavailable marker from a temporary failure is retried',
    () async {
      final cacheDir = await service.getCacheDirectory();
      final marker = File(
        p.join(cacheDir.path, 'temporary_failure.unavailable'),
      );
      await marker.writeAsString('unavailable');

      await service.getCachedVideoPath('temporary_failure');

      expect(service.unavailableIds.contains('temporary_failure'), isFalse);
      expect(await marker.exists(), isFalse);
    },
  );

  test(
    'old private-video markers are cleared instead of hiding the video',
    () async {
      final cacheDir = await service.getCacheDirectory();
      final marker = File(p.join(cacheDir.path, 'private_video.unavailable'));
      await marker.writeAsString(
        'confirmed_tiktok_unavailable_v1:This video is private',
      );

      await service.getCachedVideoPath('private_video');

      expect(service.unavailableIds.contains('private_video'), isFalse);
      expect(await marker.exists(), isFalse);
    },
  );

  test('network errors do not hide a video as deleted', () async {
    service.dispose();
    service = TikTokVideoCacheService(
      cacheDirectory: tempDir,
      outputDownloader: (id, url, onProgress) async {
        throw const SocketException('Connection timed out');
      },
    );
    final finalState = service.stateStream.firstWhere(
      (state) => state.status == TikTokVideoStatus.idle,
    );

    await service.requestVideo(
      '7444444444444444444',
      url: 'https://www.tiktokv.com/share/video/7444444444444444444/',
    );
    final state = await finalState.timeout(const Duration(seconds: 5));

    expect(service.unavailableIds, isEmpty);
    expect(state.errorMessage, contains('Connexion à TikTok impossible'));
  });

  test(
    'TikTok login and audience gates stay retryable and show guidance',
    () async {
      service.dispose();
      service = TikTokVideoCacheService(
        cacheDirectory: tempDir,
        outputDownloader: (id, url, onProgress) async {
          throw StateError(
            'yt-dlp exited with code 1. This post may not be comfortable '
            'for some audiences. Log in for access. Use --cookies-from-browser.',
          );
        },
      );
      final finalState = service.stateStream.firstWhere(
        (state) => state.status == TikTokVideoStatus.idle,
      );

      await service.requestVideo(
        '7444444444444444445',
        url: 'https://www.tiktokv.com/share/video/7444444444444444445/',
      );
      final state = await finalState.timeout(const Duration(seconds: 5));

      expect(state.errorMessage, contains('session connectée'));
      expect(state.errorMessage, contains('Chrome si tu utilises Chrome'));
      expect(service.unavailableIds, isEmpty);
    },
  );

  test('a confirmed 404 hides the video and persists its status', () async {
    service.dispose();
    service = TikTokVideoCacheService(
      cacheDirectory: tempDir,
      outputDownloader: (id, url, onProgress) async {
        throw StateError('TikTok returned HTTP 404: Not Found');
      },
    );
    final finalState = service.stateStream.firstWhere(
      (state) => state.status == TikTokVideoStatus.unavailable,
    );

    await service.requestVideo(
      '7555555555555555555',
      url: 'https://www.tiktokv.com/share/video/7555555555555555555/',
    );
    await finalState.timeout(const Duration(seconds: 5));

    expect(service.unavailableIds, contains('7555555555555555555'));
  });

  test('checkAvailability returns false and records video when video is already in unavailableIds', () async {
    final cacheDir = await service.getCacheDirectory();
    final marker = File(p.join(cacheDir.path, 'known_dead_123.unavailable'));
    await marker.writeAsString('confirmed_tiktok_unavailable_v1:404 Not Found');

    await service.getCachedVideoPath('known_dead_123');
    expect(service.isUnavailable('known_dead_123'), isTrue);

    final isAvailable = await service.checkAvailability('known_dead_123');
    expect(isAvailable, isFalse);
  });

  test('checkAvailability returns true when video is already downloaded locally', () async {
    final cacheDir = await service.getCacheDirectory();
    final videoFile = File(p.join(cacheDir.path, 'downloaded_vid_456.mp4'));
    await videoFile.writeAsBytes(List.filled(2048, 1));

    final isAvailable = await service.checkAvailability('downloaded_vid_456');
    expect(isAvailable, isTrue);

    if (await videoFile.exists()) await videoFile.delete();
  });

  group('probeAvailability', () {
    late HttpServer server;
    var status = 200;
    var body = '';

    String page(Map<String, dynamic> detail) =>
        '<html><script id="__UNIVERSAL_DATA_FOR_REHYDRATION__" '
        'type="application/json">'
        '${jsonEncode({
          '__DEFAULT_SCOPE__': {'webapp.video-detail': detail},
        })}</script></html>';

    Future<TikTokAvailability> probe([String id = 'v1']) =>
        service.probeAvailability(
          id,
          url: 'http://127.0.0.1:${server.port}/video/$id',
        );

    setUp(() async {
      // The test binding answers every HttpClient with a 400: use the real one.
      HttpOverrides.global = null;
      status = 200;
      body = '';
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) {
        request.response
          ..statusCode = status
          ..write(body)
          ..close();
      });
    });
    tearDown(() => server.close(force: true));

    test('HTTP 404 is deleted', () async {
      status = 404;
      expect(await probe(), TikTokAvailability.deleted);
    });

    test('code 10204 without item is deleted', () async {
      body = page({'statusCode': 10204, 'statusMsg': "item doesn't exist"});
      expect(await probe(), TikTokAvailability.deleted);
    });

    test('code 10222 is private', () async {
      body = page({'statusCode': 10222, 'statusMsg': ''});
      expect(await probe(), TikTokAvailability.private);
    });

    test('status_self_see is private', () async {
      body = page({'statusCode': 10000, 'statusMsg': 'status_self_see'});
      expect(await probe(), TikTokAvailability.private);
    });

    test('an item struct means available even with a status message', () async {
      body = page({
        'statusCode': 0,
        'statusMsg': '',
        'itemInfo': {
          'itemStruct': {'id': 'v1'},
        },
      });
      expect(await probe(), TikTokAvailability.available);
    });

    test('rate limits, protections and unreadable pages are unknown', () async {
      status = 429;
      expect(await probe(), TikTokAvailability.unknown);
      status = 503;
      expect(await probe(), TikTokAvailability.unknown);
      status = 200;
      body = '<html>captcha</html>';
      expect(await probe(), TikTokAvailability.unknown);
    });

    test('a refused connection is unknown', () async {
      final port = server.port;
      await server.close(force: true);
      expect(
        await service.probeAvailability(
          'v1',
          url: 'http://127.0.0.1:$port/video/v1',
        ),
        TikTokAvailability.unknown,
      );
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    });

    test('probing never records, checkAvailability does', () async {
      status = 404;
      await probe('gone_1');
      expect(service.unavailableIds, isEmpty);

      final available = await service.checkAvailability(
        'gone_1',
        url: 'http://127.0.0.1:${server.port}/video/gone_1',
      );
      expect(available, isFalse);
      expect(service.unavailableIds, contains('gone_1'));
    });
  });

  group('recordUnavailableBatch', () {
    test('records every id, notifies once and survives a reload', () async {
      final events = <Set<String>>[];
      final sub = service.unavailableIdsStream.listen(events.add);

      await service.recordUnavailableBatch({
        'a': TikTokAvailability.deleted,
        'b': TikTokAvailability.private,
      });
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(1));
      expect(service.unavailableIds, {'a', 'b'});

      final index = File(p.join(tempDir.path, 'unavailable_index.json'));
      expect(jsonDecode(await index.readAsString()), unorderedEquals(['a', 'b']));

      // A fresh service trusts the markers: they are not wiped as legacy ones.
      final reloaded = TikTokVideoCacheService(cacheDirectory: tempDir);
      expect(await reloaded.getCachedVideoPath('a'), isNull);
      expect(await reloaded.getCachedVideoPath('b'), isNull);
      expect(reloaded.isUnavailable('a'), isTrue);
      expect(reloaded.isUnavailable('b'), isTrue);
      reloaded.dispose();
      await sub.cancel();
    });

    test('markers carry the reason', () async {
      await service.recordUnavailableBatch({
        'gone': TikTokAvailability.deleted,
        'hidden': TikTokAvailability.private,
      });
      final gone = File(p.join(tempDir.path, 'gone.unavailable'));
      final hidden = File(p.join(tempDir.path, 'hidden.unavailable'));
      expect(await gone.readAsString(), contains('10204'));
      expect(await hidden.readAsString(), contains('10222'));
    });

    test('ignores available and unknown results', () async {
      await service.recordUnavailableBatch({
        'ok': TikTokAvailability.available,
        'later': TikTokAvailability.unknown,
      });
      expect(service.unavailableIds, isEmpty);
    });
  });
}

