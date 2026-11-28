# TikTok archive: one list per account

## Intent

The user owns several TikTok accounts and imports an archive for each. Today there is a single
catalog, so archives mix and it is impossible to tell which account a list comes from. Each
account gets its own separate list, its name is always visible, and a selector appears as soon as
a second account exists.

## Goals

- One independent catalog per account (videos, collections, suggestions, sounds, totals).
- The current catalog becomes the first account, renamable, with nothing lost.
- Every account name is editable by the user.
- Future imports (file or extension sync) land in the right account, never in the wrong one.
- The account name is always displayed in the archive screen; the selector only appears with 2+
  accounts (decided: with one account the name is a plain label, tap to rename).

## Non-goals / anti-goals

- No merging of accounts, no cross-account search, no cross-account stats.
- No TikTok login or API call to resolve a profile; detection is local.
- Never mix two accounts silently. When the target is ambiguous, ask or refuse; never guess.
- The 8 design-specific archive views are not rewritten.

## Approaches considered

1. **Account field on every item, single big catalog** — filter at display time. Rejected: every
   view, merge and sync path must filter; one forgotten filter leaks accounts into each other.
2. **One catalog file per account, active account exposed as `state.catalog`** (chosen) — the
   notifier loads the active account's catalog into the existing `catalog` field, so the 8 views,
   merger and reconciliation keep working; what changes is storage, repository, notifier, the sync
   entry point and a shared header widget.
3. **Separate providers per account** — Rejected: forces every view to take an account parameter.

## Design

### Data model
- `TikTokArchiveAccount { id, displayName, handle? }`. `id` is generated once and never shown;
  `handle` is the TikTok `userName` (lower-cased, no `@`) when known, used only for matching.
- Persisted in `tiktok_archive/accounts.json`: `{ activeId, accounts: [...] }`.
- Catalog of account `X`: `tiktok_archive/accounts/<id>/tiktok_archive_catalog.json`, with the
  existing 3-backup rotation, per account.
- `TikTokArchiveStorage` and `ITikTokArchiveRepository` take an `accountId` on every call
  (`getCachedCatalog`, `saveCatalog`, `importFromFile`, backup, clear). The merge of an import
  happens against the **target** account's stored catalog, never against whatever is displayed.
- The video cache and the "unavailable ids" list stay global (keyed by video id, shared safely).

### Target account is captured, not read late
Every import and every sync captures its target `accountId` when it starts and uses it until it
ends. Switching account while an import runs does not redirect it. The result message names the
account ("42 videos added to «Perso»").

### Migration (first launch after the update)
If `tiktok_archive/tiktok_archive_catalog.json` exists and `accounts.json` does not: create the
account "Mon compte" (no handle), move the catalog and its backups into its folder, set it active.
Move only after the new file is written and re-read successfully; on any failure leave the old
file untouched and keep loading it as today (the app must never lose the catalog).
`loadLegacyCatalogs()` (recovery from an older app-data folder) keeps working and only feeds the
first account, and only when that account is empty.

### Detecting the account
- **File import**: `TikTokArchiveParser` reads `Profile And Settings → Profile Info → ProfileMap →
  userName` when present (full exports). The exact path is an assumption from the known export
  format; it must be checked against a real export during implementation, and its absence is a
  normal case.
  - Handle matches an account → import there.
  - No account exists yet → create one named after the handle.
  - Handle unknown but accounts exist → ask once: pick an existing account (those without a
    handle listed first, this covers the migrated "Mon compte" and renamed TikTok handles) or
    "New account @handle". Picking an existing one stores the handle on it.
  - File without a handle → ask once which account it belongs to (or "New account").
- **Extension sync**: a sync is started from the app, so it is bound to the account active when the
  request is sent. The extension adds `accountHandle` = the **logged-in** user's `uniqueId`
  (`webapp.app-context.user`), not the viewed profile (the existing `tikTokProfileSecUid` prefers
  the viewed profile, which may be someone else's; it must not be reused for this).
  - Handle equals the bound account's handle → apply.
  - Bound account has no handle → apply and store the handle.
  - Handle differs → **refuse**, apply nothing, show: "This TikTok session is @x but the active
    account is «Y». Switch account or log in to the right one." No dialog from the server layer.
  - Field absent (old extension) → apply to the bound account, as today.
- **Startup auto-discovery** (the hardcoded `user_data_tiktok.json` default path in `_init`):
  only runs when no account exists yet. It never prompts and never touches an existing account.

### UI
- Shared widget `TikTokAccountHeader`, added to each of the 8 archive views' header:
  - 1 account: the account name as a label (tap → rename).
  - 2+ accounts: the name becomes a selector (menu: switch, rename, delete account).
- Switching loads that account's catalog into `state.catalog`, resets filters and selection, and
  remembers `activeId`.
- Delete account: confirmation stating how many videos will be removed and that it cannot be
  undone; removes its folder and backups; not available when only one account remains.
- Showcase mode: one fake account, header not interactive.
- Strings in fr/en/ar like the rest of the app.

### Edge cases
- Rename to an empty or duplicate name: refused with an inline message.
- Import finishes for account A while B is shown: stay on B, message names A (no forced switch).
- Corrupt `accounts.json`: rebuild it from the `accounts/*` folders (names fall back to
  "Mon compte", "Compte 2", …).
- The same video liked on two accounts exists in both catalogs independently; downloads and the
  shared video cache are unaffected.
- Large catalogs: only the active account is held in memory.
- A TikTok user renaming their handle is handled by the "pick an existing account" prompt; there
  is no automatic merge.

## Tests (no real long timers)
- Storage: per-account save/load/backup/clear; migration success; migration failure leaves the old
  file and still loads it; corrupt `accounts.json` rebuilt.
- Notifier: switch isolates catalogs; import keeps its captured target when the user switches
  mid-import; handle routing (match / none exist / unknown with accounts / absent); rename and
  delete rules; auto-discovery skipped when an account exists.
- Sync (`local_server_service`): matching handle applies; differing handle refuses and changes
  nothing; absent handle applies to the bound account; bound account without handle stores it.
- Parser: handle extracted from a full-export fixture; absent handle returns null.
- Widget: header shows a label with 1 account, a selector with 2+.
- Extension (node): `accountHandle` taken from the logged-in user and included in the sync message.

## Left to the builder
Exact visuals of the header per design (follow each design's existing header style), dialog copy,
and the exact JSON path of the logged-in user's `uniqueId` in the TikTok page state.
