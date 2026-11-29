import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/archive/data/services/tiktok_availability_verifier.dart';
import 'package:tapload/features/archive/data/services/tiktok_video_cache_service.dart';

List<TikTokVerifyTarget> _targets(Iterable<String> ids) => [
  for (final id in ids) (id: id, url: 'https://www.tiktok.com/@/video/$id'),
];

void main() {
  late List<Duration> delays;
  late List<Map<String, TikTokAvailability>> flushes;

  setUp(() {
    delays = [];
    flushes = [];
  });

  TikTokAvailabilityVerifier verifier(
    TikTokAvailabilityProbe probe, {
    int concurrency = 4,
    int retryPasses = 2,
    int batchSize = 50,
  }) => TikTokAvailabilityVerifier(
    probe: probe,
    concurrency: concurrency,
    pause: const Duration(milliseconds: 100),
    retryDelay: const Duration(seconds: 60),
    retryPasses: retryPasses,
    batchSize: batchSize,
    delay: (d) async => delays.add(d),
  );

  Future<TikTokVerifyResult> run(
    TikTokAvailabilityVerifier v,
    List<TikTokVerifyTarget> targets, {
    void Function(TikTokVerifyProgress)? onProgress,
  }) => v.run(
    targets,
    onFound: (found) async => flushes.add(found),
    onProgress: onProgress,
  );

  test('reports deleted and private ids in batches and counts them', () async {
    final ids = [
      for (var i = 0; i < 70; i++) 'd$i',
      for (var i = 0; i < 20; i++) 'p$i',
      for (var i = 0; i < 30; i++) 'a$i',
    ];
    final result = await run(
      verifier(
        (id, url) async => id.startsWith('d')
            ? TikTokAvailability.deleted
            : id.startsWith('p')
            ? TikTokAvailability.private
            : TikTokAvailability.available,
        concurrency: 1,
      ),
      _targets(ids),
    );

    expect(result.checked, 120);
    expect(result.deleted, 70);
    expect(result.private, 20);
    expect(result.unresolved, 0);
    final all = {for (final f in flushes) ...f};
    expect(all.length, 90);
    expect(all.values.where((r) => r == TikTokAvailability.private), hasLength(20));
    expect(all.keys.any((id) => id.startsWith('a')), isFalse);
    expect(flushes.length, greaterThan(1));
    expect(flushes.every((f) => f.length <= 50), isTrue);
  });

  test('an unknown answer is retried later and can resolve', () async {
    var calls = 0;
    final result = await run(
      verifier((id, url) async {
        calls++;
        return calls == 1
            ? TikTokAvailability.unknown
            : TikTokAvailability.deleted;
      }),
      _targets(['x']),
    );

    expect(calls, 2);
    expect(result.deleted, 1);
    expect(result.unresolved, 0);
    expect(delays, contains(const Duration(seconds: 60)));
  });

  test('ids that stay unknown are never reported and stay unresolved', () async {
    var calls = 0;
    final result = await run(
      verifier((id, url) async {
        calls++;
        return TikTokAvailability.unknown;
      }),
      _targets(['x', 'y']),
    );

    expect(calls, 2 * 3, reason: 'first pass plus two retry passes');
    expect(result.checked, 0);
    expect(result.unresolved, 2);
    expect(flushes.expand((f) => f.keys), isEmpty);
  });

  test('a throwing probe counts as unknown', () async {
    final result = await run(
      verifier((id, url) async => throw StateError('boom'), retryPasses: 0),
      _targets(['x']),
    );
    expect(result.unresolved, 1);
    expect(result.deleted, 0);
  });

  test('the pause doubles while TikTok keeps refusing, then resets', () async {
    var calls = 0;
    await run(
      verifier((id, url) async {
        calls++;
        return calls <= 3
            ? TikTokAvailability.unknown
            : TikTokAvailability.available;
      }, concurrency: 1, retryPasses: 0),
      _targets(['a', 'b', 'c', 'd', 'e']),
    );

    expect(delays, [
      const Duration(milliseconds: 200),
      const Duration(milliseconds: 400),
      const Duration(milliseconds: 800),
      const Duration(milliseconds: 100),
    ]);
  });

  test('never runs more probes at once than the concurrency', () async {
    var inFlight = 0;
    var peak = 0;
    await run(
      verifier((id, url) async {
        inFlight++;
        peak = math.max(peak, inFlight);
        await Future<void>.delayed(Duration.zero);
        inFlight--;
        return TikTokAvailability.available;
      }),
      _targets([for (var i = 0; i < 20; i++) 'v$i']),
    );
    expect(peak, 4);
  });

  test('stop ends the run and still hands over what was confirmed', () async {
    late TikTokAvailabilityVerifier v;
    var calls = 0;
    v = verifier((id, url) async {
      calls++;
      if (calls == 3) v.stop();
      return TikTokAvailability.deleted;
    }, concurrency: 1);

    final result = await run(v, _targets(['a', 'b', 'c', 'd', 'e']));

    expect(calls, 3);
    expect(result.deleted, 3);
    expect(result.unresolved, 2);
    expect({for (final f in flushes) ...f}.keys, {'a', 'b', 'c'});
  });

  test('progress ends with every target checked', () async {
    TikTokVerifyProgress? last;
    await run(
      verifier((id, url) async => TikTokAvailability.available),
      _targets(['a', 'b', 'c']),
      onProgress: (p) => last = p,
    );
    expect(last?.checked, 3);
    expect(last?.total, 3);
  });
}
