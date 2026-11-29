import 'dart:async';
import 'dart:math' as math;

import 'tiktok_video_cache_service.dart' show TikTokAvailability;

typedef TikTokAvailabilityProbe =
    Future<TikTokAvailability> Function(String id, String url);

typedef TikTokVerifyTarget = ({String id, String url});

class TikTokVerifyProgress {
  final int checked;
  final int total;
  final int deleted;
  final int private;

  const TikTokVerifyProgress({
    required this.checked,
    required this.total,
    required this.deleted,
    required this.private,
  });
}

class TikTokVerifyResult {
  final int checked;
  final int deleted;
  final int private;

  /// Targets TikTok never answered for (or that a stop left unchecked).
  final int unresolved;

  const TikTokVerifyResult({
    required this.checked,
    required this.deleted,
    required this.private,
    required this.unresolved,
  });
}

/// Probes many videos gently: a few at a time, a pause after each probe, a
/// longer one while TikTok refuses, and later passes for the ones it did not
/// answer. Only conclusive answers are handed over; [stop] ends it cleanly.
/// One instance runs once.
class TikTokAvailabilityVerifier {
  final TikTokAvailabilityProbe probe;
  final int concurrency;
  final Duration pause;
  final Duration retryDelay;
  final int retryPasses;
  final int batchSize;
  final Future<void> Function(Duration) _delay;
  final Completer<void> _stop = Completer<void>();

  TikTokAvailabilityVerifier({
    required this.probe,
    this.concurrency = 4,
    this.pause = const Duration(milliseconds: 400),
    this.retryDelay = const Duration(seconds: 60),
    this.retryPasses = 2,
    this.batchSize = 50,
    Future<void> Function(Duration)? delay,
  }) : _delay = delay ?? Future<void>.delayed;

  bool get stopped => _stop.isCompleted;

  void stop() {
    if (!_stop.isCompleted) _stop.complete();
  }

  Future<void> _wait(Duration duration) =>
      Future.any([_delay(duration), _stop.future]);

  /// [onFound] receives the confirmed deleted/private ids every [batchSize]
  /// answers and once more at the end, one call at a time.
  Future<TikTokVerifyResult> run(
    List<TikTokVerifyTarget> targets, {
    required Future<void> Function(Map<String, TikTokAvailability> found)
    onFound,
    void Function(TikTokVerifyProgress progress)? onProgress,
  }) async {
    var checked = 0;
    var deleted = 0;
    var privates = 0;
    var sinceFlush = 0;
    var unknownStreak = 0;
    final found = <String, TikTokAvailability>{};
    var flushing = Future<void>.value();

    Future<void> flush() {
      final batch = Map<String, TikTokAvailability>.of(found);
      found.clear();
      sinceFlush = 0;
      if (batch.isNotEmpty) flushing = flushing.then((_) => onFound(batch));
      onProgress?.call(
        TikTokVerifyProgress(
          checked: checked,
          total: targets.length,
          deleted: deleted,
          private: privates,
        ),
      );
      return flushing;
    }

    var pending = targets;
    for (var pass = 0; pass <= retryPasses; pass++) {
      if (pending.isEmpty || stopped) break;
      if (pass > 0) {
        await _wait(retryDelay);
        if (stopped) break;
      }
      final current = pending;
      final retry = <TikTokVerifyTarget>[];
      var cursor = 0;

      Future<void> worker() async {
        while (!stopped && cursor < current.length) {
          final target = current[cursor++];
          TikTokAvailability result;
          try {
            result = await probe(target.id, target.url);
          } catch (_) {
            result = TikTokAvailability.unknown;
          }
          if (result == TikTokAvailability.unknown) {
            unknownStreak++;
            retry.add(target);
          } else {
            unknownStreak = 0;
            checked++;
            if (result == TikTokAvailability.deleted) deleted++;
            if (result == TikTokAvailability.private) privates++;
            if (result != TikTokAvailability.available) {
              found[target.id] = result;
            }
            if (++sinceFlush >= batchSize) await flush();
          }
          if (cursor < current.length) {
            // shortcut: doubling capped at 2^6 x pause, upgrade if TikTok needs longer.
            await _wait(pause * (1 << math.min(unknownStreak, 6)));
          }
        }
      }

      await Future.wait([for (var i = 0; i < concurrency; i++) worker()]);
      pending = retry;
    }
    await flush();
    return TikTokVerifyResult(
      checked: checked,
      deleted: deleted,
      private: privates,
      unresolved: targets.length - checked,
    );
  }
}
