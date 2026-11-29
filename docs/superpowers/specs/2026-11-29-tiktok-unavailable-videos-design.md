# TikTok archive: unavailable videos

Date: 2026-11-29. Status: decisions validated by the user, implementing.

## Problem

After a collections sync, most of the favorites that stay "unclassified" are not
filed anywhere because they are gone from TikTok (measured on one archive:
71 % deleted, 9 % private, 20 % available). They clutter the archive and the
counters, and the user cannot tell why they were not classified.

## Behaviour

1. **Check after a sync.** When the extension sync of an account succeeds, a
   background verifier probes that account's remaining unclassified favorites
   (`isFavorite && collectionIds.isEmpty`) with the same HTTP probe as
   `TikTokVideoCacheService.checkAvailability` (`webapp.video-detail` payload).
   The probe now returns a reason: `available`, `deleted` (HTTP 404, code 10204,
   "item doesn't exist"), `private` (10222, `status_self_see`, `item_privacy`) or
   `unknown`. 429, 503, other statuses, network errors and unreadable pages are
   `unknown`: never counted as unavailable, retried later (two extra passes after
   a pause, exponential back-off while TikTok keeps refusing).
2. **Pace.** 4 workers, 400 ms pause after each probe (about 4 requests per second,
   roughly an hour for 14 000 videos). One run at a time; a new sync of any account
   stops the previous run (its remaining ids are simply checked again next time).
   The run stops cleanly when the notifier is disposed.
3. **Remember.** Confirmed ids go to the cache service in batches of 50: one
   `<id>.unavailable` marker with a canonical reason each, one write of
   `unavailable_index.json`, one notification (not one per video). Resuming is free:
   known ids are skipped, and they are already out of the catalog.
4. **Remove from the archive.** After each batch the account's catalog goes through
   the existing `_purgeUnavailable` (videos, collection counts, favorites/likes
   totals, so suggestions and counters follow) and is committed with
   `_commitCatalog(accountId, …)`: only the account the sync was started for, never
   the displayed one by default. The unavailable cache stays global by video id.
5. **Never delete files.** Downloaded files and `downloadListProvider` rows are not
   touched: the local copy still plays and is often the only one left.
6. **One line in the sync message.** The notifier keeps the base message of the
   sync and puts one line in front of it (the designs cut a long message to one
   line, so a trailing tally would never be seen), refreshed with each batch and at the end:
   running `Vérification 3 200/14 044 · 2 800 introuvables (2 100 supprimées, 700 privées)`,
   done `11 200 introuvables (8 900 supprimées, 2 300 privées)`. Nothing is shown when
   nothing is found. Words come from the ARB files (fr, en, ar). Every design already
   renders `syncMessage`, so none needs a change.

## Where it lives

- `tiktok_video_cache_service.dart`: `TikTokAvailability`, `probeAvailability`
  (no recording), `recordUnavailableBatch`; `checkAvailability` keeps its
  contract on top of them.
- `tiktok_availability_verifier.dart` (new): pool, pause, back-off, retry,
  batching, stop. Probe and delays are injected, so tests use no network and no
  real timers.
- `tiktok_archive_provider.dart`: `applyCollectionSync(verifyUnavailable: true)`
  starts the run for the account the request belongs to; the local server passes
  the flag, nothing else does (existing tests stay offline).
- `tiktok_video_cache_provider.dart`: factory provider for the verifier, the
  seam tests override.

## Known limits

- The tally of a line is per run (a new sync starts a new one): videos already removed are not counted again; the
  line shows only what that run found.
- Videos still `unknown` after the retry passes are left in place and checked
  again at the next sync; the line does not mention them.
- Available videos are re-probed at each sync (no negative cache).
