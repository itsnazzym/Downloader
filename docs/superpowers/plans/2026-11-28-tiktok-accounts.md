# TikTok archive accounts Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** One separate TikTok archive catalog per account, with an always-visible account name, a selector shown only with 2+ accounts, editable names, and imports/syncs routed to the right account.

**Architecture:** One catalog file per account under `tiktok_archive/accounts/<id>/`, registry in `tiktok_archive/accounts.json`. `TikTokArchiveState.catalog` keeps meaning "the active account's catalog", so the 8 archive designs, merger and reconciliation are untouched. Every import, sync and mutation captures its target account id when it starts and saves to that account only.

**Tech Stack:** Flutter/Dart, Riverpod `StateNotifier`, `compute` isolates, JS browser extension (`extension/shared`, node `--test`), ARB localization (fr/en/ar).

**Spec:** `docs/superpowers/specs/2026-11-28-tiktok-accounts-design.md`

## Global Constraints

- Work in a git worktree on branch `feat/tiktok-accounts`. `lib/core/services/local_server_service.dart` has an unrelated uncommitted edit in the main checkout (the `close()` detach fix): never include it in these commits.
- flutter is not in PATH: use `C:\Users\entre\dev-tools\flutter\bin\flutter.bat`. Windows: write files with the Write tool, not heredocs.
- Code, identifiers and commit messages in English; UI strings go through ARB (`lib/l10n/app_{fr,en,ar}.arb`) then `flutter gen-l10n`.
- Tests never use long real timers (fake timers / short timeouts). Every storage test uses a temp `supportDirectory`, never the real app-data folder.
- The catalog must never be lost: migration moves only after the new file is written and re-read; any failure leaves the old file and keeps loading it.
- Handle format: `userName` lower-cased, no leading `@`, trimmed; empty string means absent.
- Default account display name: "Mon compte" (fr), "My account" (en), "حسابي" (ar) for the migrated/first account; further defaults "Compte N" / "Account N" / "حساب N".
- Existing test fakes implement `ITikTokArchiveRepository` (single-account interface); **do not change that interface**. Non-production repositories are treated as single-account.
- Extension copies in `extension/chrome` and `extension/firefox` are generated from `extension/shared` by `dart run tool/build_extension.dart`; run it after editing `shared/` and commit the copies.

## Review Focus

- Switching account while an import, sync, collection purge or download batch is running must not write into the newly active account.
- A sync from a TikTok session of another account must change nothing and say so.
- Migrated account has no handle: the first handle-bearing import must ask, never create a duplicate.
- Corrupt/missing `accounts.json`, and a registry that cannot be loaded at all (tests, plugin failure): the app still opens on a single in-memory default account.
- Deleting the last remaining account is impossible; deleting the active one activates another.
- Old extension (no `accountHandle`) keeps syncing into the bound account.

---

### Task 1: Account entities, per-account storage, registry store, migration

**Files:**
- Create: `lib/features/archive/domain/entities/tiktok_archive_account.dart`
- Create: `lib/features/archive/data/datasources/tiktok_account_store.dart`
- Modify: `lib/features/archive/data/datasources/tiktok_archive_storage.dart`
- Test: `test/features/archive/tiktok_account_store_test.dart`

**Interfaces:**
- Produces:
  - `class TikTokArchiveAccount { final String id; final String displayName; final String? handle; copyWith({String? displayName, String? handle}); toJson(); factory fromJson(Map<String,dynamic>) }` (immutable, `==`/`hashCode` on all fields).
  - `class TikTokAccountRegistry { final String activeId; final List<TikTokArchiveAccount> accounts; TikTokArchiveAccount get active; copyWith(...); toJson(); fromJson }`.
  - `String? normalizeTikTokHandle(String? raw)` top-level in the account entity file (trim, strip leading `@`, lower-case, empty → null).
  - `TikTokArchiveStorage({Directory? supportDirectory, String? accountId})`: with `accountId` the catalog lives in `tiktok_archive/accounts/<id>/`; without it the legacy root path is used (existing tests keep passing). All existing methods keep their names. `loadLegacyCatalogs` must compute the support directory independently of the catalog folder depth.
  - `class TikTokAccountStore { TikTokAccountStore({Directory? supportDirectory}); Future<TikTokAccountRegistry> load({required String defaultName}); Future<void> save(TikTokAccountRegistry r); Future<void> deleteAccountFiles(String accountId); static String newId(); }`.

- [ ] **Step 1: Write failing tests** in `tiktok_account_store_test.dart` (temp dir per test):
  - `fresh install: load creates one default account, active, no files moved`.
  - `migrates legacy catalog and its .bak files into accounts/<id>/ and removes the old root files`.
  - `migration failure (accounts/<id> path blocked by a file) leaves the legacy catalog in place and load still returns one account whose storage reads it` — implement by making the target path unwritable (create a *file* where the account directory must be) and asserting the legacy file still exists and `TikTokArchiveStorage(supportDirectory: dir).loadCatalog()` still returns it; the returned registry then uses `accountId` null-compatible fallback: assert `registry.accounts.single.id == TikTokAccountStore.legacyAccountId` (`'legacy'`), a constant whose `TikTokArchiveStorage(accountId: 'legacy')` resolves to the legacy root path.
  - `corrupt accounts.json is rebuilt from accounts/* folders; names "Compte 2"-style via defaultName`.
  - `save/load round-trip keeps handle and activeId`.
  - `deleteAccountFiles removes the account folder including backups`.
  - Storage: `per-account save/load/backup/clear are isolated` (two ids, different videos) and `loadLegacyCatalogs still finds sibling-folder catalogs from an account-scoped storage`.

- [ ] **Step 2: Run** `flutter test test/features/archive/tiktok_account_store_test.dart` — expect FAIL (types missing).

- [ ] **Step 3: Implement** the entities, the `accountId` constructor parameter + path logic in storage (create `accounts/<id>` lazily), and `TikTokAccountStore`. Migration algorithm in `load`: read `accounts.json` if valid → return; if missing/corrupt and `accounts/*` folders exist → rebuild; else if legacy root catalog exists → copy catalog + `.bak-*` into the new account folder, re-read the copy with `jsonDecode`, only then delete the originals, write `accounts.json`; on any exception log a warning and return the `'legacy'` single-account registry without writing anything; else create the default empty account.

- [ ] **Step 4: Run** the new test file plus `flutter test test/features/archive/tiktok_archive_merger_test.dart` — expect PASS.

- [ ] **Step 5: Commit** `feat(archive): per-account catalog storage and account registry`.

---

### Task 2: Read the account handle from an export

**Files:**
- Modify: `lib/features/archive/data/datasources/tiktok_archive_parser.dart`
- Test: `test/features/archive/tiktok_archive_parser_test.dart` (extend)

**Interfaces:**
- Produces: `static Future<String?> TikTokArchiveParser.readHandleFromFile(String filePath)` and `static Future<String?> readHandleFromString(String json)` (both via `compute`, return `normalizeTikTokHandle(...)`).
- Consumes: `normalizeTikTokHandle` (Task 1).

- [ ] **Step 1: Write failing tests**: `reads Profile And Settings → Profile Info → ProfileMap → userName` (value `"@Some.User "` → `some.user`); `returns null for a Likes-and-Favorites-only export`; `returns null when userName is not a string`; `parseFromFile still ignores the profile section` (same catalog as before).
- [ ] **Step 2: Run** `flutter test test/features/archive/tiktok_archive_parser_test.dart` — FAIL.
- [ ] **Step 3: Implement** a top-level isolate function that decodes the JSON and walks the map defensively (any non-Map step → null). Before finishing, open a real export if the user has one on disk (`C:\Users\entre\Downloads\tiktok_data\`) and confirm the path; if the key differs, adapt the walker and the fixture, and note it in the commit.
- [ ] **Step 4: Run** the parser test file — PASS.
- [ ] **Step 5: Commit** `feat(archive): read the TikTok handle from an export`.

---

### Task 3: Accounts in the notifier (state, switch, rename, delete, captured target)

**Files:**
- Modify: `lib/features/archive/data/repositories/tiktok_archive_repository_impl.dart`
- Modify: `lib/features/archive/presentation/providers/tiktok_archive_provider.dart`
- Test: `test/features/archive/tiktok_accounts_notifier_test.dart`

**Interfaces:**
- Consumes: Task 1 types.
- Produces:
  - `TikTokArchiveRepositoryImpl.forAccount(String accountId) -> TikTokArchiveRepositoryImpl` (new instance over `TikTokArchiveStorage(supportDirectory: <same>, accountId: accountId)`; constructor gains `Directory? supportDirectory`).
  - `final tikTokAccountStoreProvider = Provider<TikTokAccountStore>((ref) => TikTokAccountStore())`.
  - `final tikTokArchiveRepositoryForProvider = Provider<ITikTokArchiveRepository Function(String accountId)>`: returns `(id) => base is TikTokArchiveRepositoryImpl ? base.forAccount(id) : base` where `base = ref.watch(tikTokArchiveRepositoryProvider)`. Add the comment `shortcut: non-production repositories are single-account, upgrade if a multi-account fake is ever needed`.
  - `TikTokArchiveState` gains `List<TikTokArchiveAccount> accounts` (default `const []`), `String? activeAccountId`, `PendingImport? pendingImport`; getter `TikTokArchiveAccount? get activeAccount`.
  - `class PendingImport { final String path; final String? handle; final bool announce; }`.
  - Notifier methods: `Future<void> switchAccount(String id)`, `Future<AccountEditResult> renameAccount(String id, String name)`, `Future<AccountEditResult> deleteAccount(String id)`, `Future<void> createAccount(String name)` (also makes it active), with `enum AccountEditResult { ok, emptyName, duplicateName, lastAccount, unknown }`.
  - Private helpers `ITikTokArchiveRepository _repoFor(String id)`, `Future<TikTokArchiveCatalog> _catalogOf(String id)` (state's when active, else repository's, else `TikTokArchiveCatalog.empty`), `Future<void> _commitCatalog(String id, TikTokArchiveCatalog c)` (saves to `_repoFor(id)`; sets `state.catalog` only if `id == state.activeAccountId`).

- [ ] **Step 1: Write failing tests** (real `TikTokArchiveRepositoryImpl(supportDirectory: temp)` + `tikTokAccountStoreProvider` override on the same temp dir, plus the existing cache-service override from `tiktok_archive_provider_test.dart`):
  - `loads the active account catalog into state.catalog and exposes accounts`.
  - `switchAccount loads the other catalog, resets filter and selection, persists activeId`.
  - `renameAccount: empty and duplicate (case-insensitive) names refused; ok persists`.
  - `deleteAccount: refuses the last account; deleting the active one activates another and removes its folder`.
  - `a mutation started on account A (deleteCollection) and finished after switchAccount(B) is saved to A and leaves B's state untouched` — use a `Completer` in a repository wrapper to hold the save.
  - `registry load failure falls back to one in-memory default account` (store provider throwing) and existing single-fake tests still pass unchanged.
  - Showcase mode: one fake account, no store access.
- [ ] **Step 2: Run** `flutter test test/features/archive/tiktok_accounts_notifier_test.dart` — FAIL.
- [ ] **Step 3: Implement.** In `_init`: load the registry (catch-all → default in-memory account `TikTokAccountStore.legacyAccountId`), set `accounts/activeAccountId`, then the existing cached-catalog logic against `_repoFor(activeId)`. Replace every `_repository.saveCatalog(...)`/`getCachedCatalog()` in mutators (`purgeUnavailableVideos`, `applyCollectionSync`, `updateCollectionMapping`, `applyCollectionSuggestions`, `resetCollectionToUnclassified`, `deleteCollection`, `purgeCollections`, `_enqueueBatch` tail, `importFromPath`) by capturing `final accountId = state.activeAccountId!` at entry and using `_catalogOf` / `_commitCatalog`. `clearCatalog()` clears the active account's catalog only (not the account). `catalog` after switching to an account with no file is `TikTokArchiveCatalog.empty`. Registry changes are saved through `tikTokAccountStoreProvider`.
- [ ] **Step 4: Run** the new file and the whole `test/features/archive/` folder — PASS.
- [ ] **Step 5: Commit** `feat(archive): accounts in the TikTok archive notifier`.

---

### Task 4: Route imports to the right account (with the ask-once prompt state)

**Files:**
- Modify: `lib/features/archive/presentation/providers/tiktok_archive_provider.dart`
- Test: `test/features/archive/tiktok_accounts_import_test.dart`

**Interfaces:**
- Consumes: `TikTokArchiveParser.readHandleFromFile` (Task 2), Task 3 helpers.
- Produces:
  - `importFromPath(String path, {bool announce = true})` now: reads the handle, then `_resolveImportTarget(handle)` → either imports at once or sets `state.pendingImport` and returns without importing.
  - `Future<void> resolvePendingImport({String? accountId, String? newAccountName})` (exactly one of the two; stores the handle on the chosen/created account; then imports) and `void cancelPendingImport()`.
  - Routing rules (pure function `TikTokImportRoute routeImport({required List<TikTokArchiveAccount> accounts, required String? handle})` returning `enum TikTokImportRoute`-style sealed result `useAccount(id) | createAccount(handle) | ask`), unit-tested directly: handle matches → use; no accounts → create; handle unknown or absent with ≥1 account → ask; a single account that **already has the same handle** matches first.
  - Startup auto-discovery (`defaultPath` branch of `_init`) runs only when `state.accounts` has exactly one account **and** that account has no catalog videos **and** no handle; it calls the import with `announce: false` and never asks (if routing says ask, it skips silently).

- [ ] **Step 1: Write failing tests**: routing table (match, case-insensitive match, none-exist create, unknown-with-accounts ask, absent-with-accounts ask); import into account A completes into A even if `switchAccount(B)` happens during the (completer-held) merge and the result message names A; `resolvePendingImport(accountId)` stores the handle on that account; `resolvePendingImport(newAccountName)` creates and activates; `cancelPendingImport` clears state and imports nothing; auto-discovery skipped when the account already has videos.
- [ ] **Step 2: Run** `flutter test test/features/archive/tiktok_accounts_import_test.dart` — FAIL.
- [ ] **Step 3: Implement** `routeImport` as a top-level pure function in the provider file's own small sibling `tiktok_import_routing.dart` (create it), then the notifier wiring. The post-import message becomes e.g. `Import terminé dans « <name> » : ...` through a new ARB-free plain string like the existing messages in this file (they are already French literals); keep the style.
- [ ] **Step 4: Run** the new file plus `flutter test test/features/archive/` — PASS.
- [ ] **Step 5: Commit** `feat(archive): route TikTok imports to the right account`.

---

### Task 5: Bind extension syncs to an account (app side + extension)

**Files:**
- Modify: `lib/features/archive/presentation/providers/tiktok_archive_provider.dart`
- Modify: `lib/core/services/local_server_service.dart` (`_handleTikTokCollectionsSync` only; do not touch the unrelated `close()` edit)
- Modify: `extension/shared/content.js`, `extension/shared/connection.js` (+ regenerated `extension/chrome/*`, `extension/firefox/*`)
- Test: `test/features/archive/tiktok_accounts_sync_test.dart`, `test/core/services/local_server_service_test.dart` (extend), `test/extension/tiktok_account_handle_test.cjs`

**Interfaces:**
- Produces (Dart): `triggerExtensionSync` records `_syncAccountId = state.activeAccountId`. `applyCollectionSync(snapshots, {required bool collectionListComplete, String? accountHandle})` and `updateCollectionMapping(...)` act on `_syncAccountId ?? activeAccountId`. Throws `class TikTokAccountMismatch implements Exception { final String sessionHandle; final String accountName; }` when `accountHandle` is non-null and the bound account has a different handle; when the bound account has no handle, stores it; when `accountHandle` is null, applies as before.
- Produces (server): in `_handleTikTokCollectionsSync` read `data['accountHandle']` (String?), pass it through; catch `TikTokAccountMismatch` → `notifier.setExtensionSyncResult(ok:false, message: 'Cette session TikTok est @<handle> mais le compte actif est « <name> ». Change de compte ou connecte-toi au bon compte TikTok.')` and send `TIKTOK_COLLECTIONS_SYNC_ACK` `{ok:false, error:'account_mismatch', requestId}`; nothing is saved.
- Produces (extension): `extractTikTokCollections` result gains `accountHandle` = the **logged-in** user's `uniqueId` from `__UNIVERSAL_DATA_FOR_REHYDRATION__ → __DEFAULT_SCOPE__['webapp.app-context'].user.uniqueId` (new function `tikTokLoggedInHandle()`, `''` when unavailable; do **not** reuse `tikTokProfileSecUid`, which prefers the viewed profile). `sendTikTokCollectionsToApp(collections, complete, requestId, accountHandle)` includes `accountHandle` only when non-empty; `MD_TIKTOK_COLLECTIONS_DATA` carries it too.

- [ ] **Step 1: Write failing tests**: Dart notifier — matching handle applies; bound account without handle stores it; differing handle throws and leaves catalogs unchanged; absent handle applies to the bound account even if the user switched account after pressing sync (bound, not active). Server test (existing `_MemoryTikTokArchiveRepository` style): mismatch → ACK `account_mismatch`, `syncStatus == failed`, catalog unchanged. Node test: loads the `content.js` function text with `vm` (same technique as `tiktok_collection_transport_test.cjs`), asserts `tikTokLoggedInHandle()` returns the app-context user's `uniqueId` and ignores `webapp.user-detail`, and that the transport message includes `accountHandle` only when non-empty.
- [ ] **Step 2: Run** the three test files (`node --test test/extension/tiktok_account_handle_test.cjs`) — FAIL.
- [ ] **Step 3: Implement** as specified. Confirm the real JSON path of the logged-in `uniqueId` by reading how `tikTokProfileSecUid` accesses `app-context.user`, and keep the function defensive (`try/catch`, `''`). Then run `dart run tool/build_extension.dart` and `dart run tool/check_extension_contract.dart` if it exists in CI.
- [ ] **Step 4: Run** `flutter test test/core/services/local_server_service_test.dart test/features/archive/`, `node --test test/extension/` — PASS.
- [ ] **Step 5: Commit** `feat(archive): bind extension syncs to the account they were started for` (include regenerated extension copies).

---

### Task 6: Account header, prompt dialog, strings, all 8 designs

**Files:**
- Create: `lib/features/archive/presentation/views/widgets/tiktok_account_header.dart`
- Create: `lib/features/archive/presentation/views/widgets/tiktok_account_dialogs.dart` (rename, delete confirmation, choose-account prompt)
- Modify: `lib/core/ui/app_shell.dart` (listen to `pendingImport`, show the prompt, same pattern as the pairing invite)
- Modify: `lib/l10n/app_{fr,en,ar}.arb` + regenerate
- Modify: the archive entry screens: `lib/features/designs/{ios,nocturne,oled,pastille,porcelaine,signal,studio,terminal}/*archive*.dart`, `lib/features/archive/presentation/views/{tiktok_archive_view.dart,desktop/tiktok_archive_desktop_view.dart,mobile/tiktok_archive_mobile_view.dart,mobile/tiktok_hub_mobile_view.dart,archive_hub_view.dart}`
- Test: `test/features/archive/tiktok_account_header_test.dart`, extend one design surface test per design family only for the header presence

**Interfaces:**
- Consumes: Task 3/4 notifier API, `AccountEditResult`.
- Produces: `class TikTokAccountHeader extends ConsumerWidget { const TikTokAccountHeader({super.key, this.compact = false, this.style}); }` where `style` is a small `TikTokAccountHeaderStyle { Color text, Color muted, Color accent, TextStyle? font }` so each design passes its own tokens (defaults derive from `Theme`). Behavior: renders nothing while `accounts` is empty; one account → label `activeAccount.displayName` (tap → rename dialog); 2+ → same label with a chevron that opens a menu (switch list with video counts, rename, delete, "New account"). Delete is hidden when only one account. `Future<void> showAccountPrompt(BuildContext, WidgetRef, PendingImport)` in the dialogs file: lists existing accounts (those without handle first) + "New account" (name field prefilled with `@handle` when known) + Cancel.
- ARB keys (fr/en/ar), e.g. `archiveAccountDefaultName`, `archiveAccountDefaultNameN` (placeholder `n`), `archiveAccountRename`, `archiveAccountDelete`, `archiveAccountDeleteConfirm` (placeholders `name`, `count`), `archiveAccountNew`, `archiveAccountPromptTitle`, `archiveAccountPromptBody`, `archiveAccountNameEmpty`, `archiveAccountNameTaken`, `archiveAccountLastOne`. Default account names in Task 1/3 come from these keys (pass `defaultName` from the notifier via a function the app shell supplies; tests use the fr literal).

- [ ] **Step 1: Write failing widget tests**: one account → shows its name, no chevron; two accounts → chevron and menu entries, tapping another account calls `switchAccount`; delete confirmation shows the video count and removes the account; rename errors surface the three messages; app shell shows the prompt when `pendingImport` is set and `resolvePendingImport` is called with the picked account; RTL (`ar`) renders without overflow.
- [ ] **Step 2: Run** `flutter test test/features/archive/tiktok_account_header_test.dart` — FAIL.
- [ ] **Step 3: Implement** the widgets, ARB entries, `flutter gen-l10n`, and add `TikTokAccountHeader` once in each archive screen's existing header area, styled with that design's tokens. Place it on the screens that have an import button (hub/empty states included) so the prompt-triggering import always has the account visible. Follow `build-ui` / `ui-states` skills for the visuals; no new colors outside each design's tokens.
- [ ] **Step 4: Run** the new test, the design surface tests (`test/features/designs/`), and `test/visual/`; fix golden/visual fakes only if the header legitimately changes them.
- [ ] **Step 5: Commit** `feat(archive): account header and import prompt in every design`.

---

### Task 7: Whole-feature verification

**Files:** none new (fixes go in the file that owns the defect).

- [ ] **Step 1:** `flutter analyze` — only the existing info-level baseline (351 infos at last count), 0 errors/warnings. `flutter test` (full suite) and `node --test test/extension/` — all green; report both counts.
- [ ] **Step 2:** Build and run Windows (`flutter build windows --release` or debug run) with a copy of the real app-data folder: confirm the existing catalog appears as "Mon compte", import a second export → prompt → second account, selector appears, switching isolates lists, rename/delete work. Take screenshots of at least two designs (1 account, 2 accounts) and the prompt, and send them.
- [ ] **Step 3:** Document in the commit/PR body what could not be checked (real browser extension sync with two TikTok sessions, a real export without `userName`).
- [ ] **Step 4:** Do not push or merge; report to the user and ask.
