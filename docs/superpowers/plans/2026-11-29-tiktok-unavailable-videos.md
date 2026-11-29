# TikTok unavailable videos Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: superpowers:executing-plans. Steps use checkbox syntax.

**Goal:** After a successful sync, probe the account's unclassified favorites, report how many are gone (deleted / private) in one line, and remove them from that account's archive without touching downloaded files.

**Architecture:** The cache service gets a reason-returning probe and a batch recorder. A new verifier (pool, pause, back-off, retry, batching, stop; probe and delays injected) feeds the notifier, which records batches, reuses `_purgeUnavailable` + `_commitCatalog(accountId, …)` and appends one line to the sync message.

**Tech Stack:** Flutter, Riverpod `StateNotifier`, gen-l10n ARB (fr/en/ar), `flutter_test`.

**Spec:** `docs/superpowers/specs/2026-11-29-tiktok-unavailable-videos-design.md`

## Global Constraints

- Code, identifiers, commit messages in English; user-visible text via ARB (fr, en, ar).
- Never delete downloaded files or touch `downloadListProvider`.
- `unknown` (429, 503, network, unreadable page) is never counted as unavailable.
- Concurrency 4, 400 ms pause, batches of 50; no real long timers or network in tests.
- Run only for the account the sync was started for.

## Review Focus

- A 429/503/timeout storm must leave the catalog untouched.
- Closing the app mid-run must stop the verifier and still persist confirmed findings.
- A sync answered while another account is displayed must not purge the displayed catalog.
- Videos downloaded locally must keep their library rows after the purge.
- A second sync during a run must stop the first run.

---

### Task 1: Reasoned probe and batch recording (cache service)

**Files:** Modify `lib/features/archive/data/services/tiktok_video_cache_service.dart`; Test `test/features/archive/tiktok_video_cache_service_test.dart` (local `HttpServer` serving the rehydration payload, passed through `url:`).

**Interfaces:**
- Produces: `enum TikTokAvailability { available, deleted, private, unknown }`;
  `Future<TikTokAvailability> probeAvailability(String videoId, {String? url, HttpClient? client})` (never records);
  `Future<void> recordUnavailableBatch(Map<String, TikTokAvailability> found)` (one marker per id, one index write, one notification);
  `checkAvailability` keeps returning `false` only for deleted/private and still records.

- [ ] Tests: 404 → deleted; code 10204 → deleted; 10222 → private; `status_self_see` → private; itemStruct present → available; 429, 503, no payload, closed port → unknown; `checkAvailability` records a deleted id; `recordUnavailableBatch` writes markers that survive a reload and notifies once.
- [ ] Run, see them fail; implement; run, see them pass.
- [ ] Commit.

### Task 2: Verifier

**Files:** Create `lib/features/archive/data/services/tiktok_availability_verifier.dart`; Test `test/features/archive/tiktok_availability_verifier_test.dart`.

**Interfaces:**
- Consumes: `TikTokAvailability`.
- Produces: `typedef TikTokAvailabilityProbe = Future<TikTokAvailability> Function(String id, String url)`;
  `class TikTokAvailabilityVerifier({required probe, int concurrency = 4, Duration pause = 400ms, Duration retryDelay = 60s, int retryPasses = 2, int batchSize = 50, Future<void> Function(Duration)? delay})`;
  `Future<TikTokVerifyResult> run(List<({String id, String url})> targets, {required Future<void> Function(Map<String, TikTokAvailability> found) onFound, void Function(TikTokVerifyProgress)? onProgress})`; `void stop()`.
  `TikTokVerifyProgress{checked,total,deleted,private}`, `TikTokVerifyResult{checked,deleted,private,unresolved}`.

- [ ] Tests: counts and `onFound` batches of 50; unknown ids retried in a later pass and resolved; ids still unknown after the passes are `unresolved`, never reported found; back-off grows with consecutive unknowns (recorded delays); at most `concurrency` probes in flight; `stop()` ends the run and still flushes confirmed findings; probe exceptions count as unknown.
- [ ] Implement, run, commit.

### Task 3: Notifier wiring

**Files:** Modify `tiktok_video_cache_provider.dart` (add `tiktokAvailabilityVerifierFactoryProvider`), `tiktok_archive_provider.dart` (`applyCollectionSync(verifyUnavailable:)`, run, sync-message line, `dispose` stops the run), `lib/core/services/local_server_service.dart` (passes the flag), `test/core/services/local_server_service_test.dart` (override the factory so it stays offline); Test `test/features/archive/tiktok_unavailable_check_test.dart`.

**Interfaces:**
- Produces: `applyCollectionSync(..., {bool verifyUnavailable = false})`; the run purges via `_purgeUnavailable` and commits to the sync's account.

- [ ] Tests: dead ids leave the account's saved catalog and counts; available stay; unknown stay; a displayed other account is untouched; `downloadListProvider` rows untouched; a second run stops the first; `dispose` stops the run; message line text while running and when done.
- [ ] Implement, run, commit.

### Task 4: Strings, line and screenshots

**Files:** Modify `lib/l10n/app_{fr,en,ar}.arb` (+ `flutter gen-l10n`); Test `test/features/designs/archive_accounts_surfaces_test.dart` (two designs showing the line).

- [ ] ARB keys `archiveUnavailableLine(count, deleted, privates)` and `archiveUnavailableProgress(done, total)`, wired in the notifier; screenshots in two designs.
- [ ] Full suite, `flutter analyze`, commit.
