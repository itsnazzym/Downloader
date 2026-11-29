import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'dart:ui' show Locale;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/tiktok_archive_account.dart';
import '../../domain/entities/tiktok_archive_catalog.dart';
import '../../domain/entities/tiktok_classification_report.dart';
import '../../domain/repositories/i_tiktok_archive_repository.dart';
import '../../data/datasources/tiktok_account_store.dart';
import '../../data/datasources/tiktok_archive_parser.dart';
import '../../data/repositories/tiktok_archive_repository_impl.dart';
import '../../data/services/tiktok_availability_verifier.dart';
import '../../data/services/tiktok_collection_reconciliation_service.dart';
import '../../../downloader/presentation/providers/downloader_provider.dart';
import '../../../../core/logger/logger_service.dart';
import '../../../../core/providers/settings_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/services/local_server_service.dart';
import '../../../../core/download/tiktok_video_url.dart';
import '../../../../core/download/download_file_resolver.dart';
import 'tiktok_import_routing.dart';
import 'tiktok_video_cache_provider.dart';
import '../../../../showcase/showcase_mode.dart';
import '../../../../showcase/showcase_data.dart';

enum TikTokStatusFilter { all, favoritesOnly, likesOnly }

enum TikTokViewMode { hub, collections, list }

enum TikTokSyncStatus { idle, waiting, complete, partial, failed }

/// Outcome of creating, renaming or deleting an account.
enum AccountEditResult {
  ok,
  emptyName,
  duplicateName,
  lastAccount,
  unknown,

  /// The account registry could not be loaded (or showcase mode): accounts
  /// cannot be managed because they could not be saved.
  unavailable,
}

/// An extension sync came from a TikTok session of another account than the
/// one it was started for; nothing was applied.
class TikTokAccountMismatch implements Exception {
  const TikTokAccountMismatch({
    required this.sessionHandle,
    required this.accountName,
  });
  final String sessionHandle;
  final String accountName;

  @override
  String toString() =>
      'TikTok session @$sessionHandle does not match account "$accountName"';
}

/// An import whose target account is ambiguous: the UI asks once, then calls
/// [TikTokArchiveNotifier.resolvePendingImport].
@immutable
class PendingImport {
  const PendingImport({
    required this.path,
    required this.handle,
    required this.announce,
  });
  final String path;
  final String? handle;
  final bool announce;
}

@immutable
class TikTokArchiveFilter {
  final String searchQuery;
  final int? selectedYear;
  final String? selectedCollection;
  final TikTokStatusFilter statusFilter;
  final bool showSounds;

  const TikTokArchiveFilter({
    this.searchQuery = '',
    this.selectedYear,
    this.selectedCollection,
    this.statusFilter = TikTokStatusFilter.all,
    this.showSounds = false,
  });

  TikTokArchiveFilter copyWith({
    String? searchQuery,
    ValueGetter<int?>? selectedYear,
    ValueGetter<String?>? selectedCollection,
    TikTokStatusFilter? statusFilter,
    bool? showSounds,
  }) {
    return TikTokArchiveFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedYear: selectedYear != null ? selectedYear() : this.selectedYear,
      selectedCollection: selectedCollection != null
          ? selectedCollection()
          : this.selectedCollection,
      statusFilter: statusFilter ?? this.statusFilter,
      showSounds: showSounds ?? this.showSounds,
    );
  }
}

@immutable
class TikTokArchiveState {
  final bool isLoading;
  final TikTokArchiveCatalog? catalog;
  final TikTokArchiveFilter filter;
  final Set<String> selectedIds;
  final String? errorMessage;
  final bool isBatchDownloading;
  final int batchCompletedCount;
  final int batchTotalCount;
  final int batchSkippedCount;
  final TikTokViewMode viewMode;
  final TikTokSyncStatus syncStatus;
  final String? syncMessage;
  final List<TikTokArchiveAccount> accounts;
  final String? activeAccountId;
  final PendingImport? pendingImport;

  const TikTokArchiveState({
    this.isLoading = false,
    this.catalog,
    this.filter = const TikTokArchiveFilter(),
    this.selectedIds = const {},
    this.errorMessage,
    this.isBatchDownloading = false,
    this.batchCompletedCount = 0,
    this.batchTotalCount = 0,
    this.batchSkippedCount = 0,
    this.viewMode = TikTokViewMode.hub,
    this.syncStatus = TikTokSyncStatus.idle,
    this.syncMessage,
    this.accounts = const [],
    this.activeAccountId,
    this.pendingImport,
  });

  TikTokArchiveAccount? get activeAccount {
    for (final account in accounts) {
      if (account.id == activeAccountId) return account;
    }
    return null;
  }

  bool get hasCatalog => catalog != null && catalog!.videos.isNotEmpty;

  TikTokArchiveState copyWith({
    bool? isLoading,
    TikTokArchiveCatalog? catalog,
    TikTokArchiveFilter? filter,
    Set<String>? selectedIds,
    String? errorMessage,
    bool? isBatchDownloading,
    int? batchCompletedCount,
    int? batchTotalCount,
    int? batchSkippedCount,
    TikTokViewMode? viewMode,
    TikTokSyncStatus? syncStatus,
    String? syncMessage,
    bool clearSyncMessage = false,
    List<TikTokArchiveAccount>? accounts,
    String? activeAccountId,
    PendingImport? pendingImport,
    bool clearPendingImport = false,
  }) {
    return TikTokArchiveState(
      isLoading: isLoading ?? this.isLoading,
      catalog: catalog ?? this.catalog,
      filter: filter ?? this.filter,
      selectedIds: selectedIds ?? this.selectedIds,
      errorMessage: errorMessage,
      isBatchDownloading: isBatchDownloading ?? this.isBatchDownloading,
      batchCompletedCount: batchCompletedCount ?? this.batchCompletedCount,
      batchTotalCount: batchTotalCount ?? this.batchTotalCount,
      batchSkippedCount: batchSkippedCount ?? this.batchSkippedCount,
      viewMode: viewMode ?? this.viewMode,
      syncStatus: syncStatus ?? this.syncStatus,
      syncMessage: clearSyncMessage ? null : syncMessage ?? this.syncMessage,
      accounts: accounts ?? this.accounts,
      activeAccountId: activeAccountId ?? this.activeAccountId,
      pendingImport: clearPendingImport
          ? null
          : pendingImport ?? this.pendingImport,
    );
  }
}

final tikTokArchiveRepositoryProvider = Provider<ITikTokArchiveRepository>((
  ref,
) {
  return TikTokArchiveRepositoryImpl();
});

/// Where a first-run export is looked for; null turns the search off.
final tikTokAutoDiscoveryPathProvider = Provider<String?>(
  (ref) => r'C:\Users\entre\Downloads\tiktok_data\user_data_tiktok.json',
);

final tikTokAccountStoreProvider = Provider<TikTokAccountStore>(
  (ref) => TikTokAccountStore(),
);

final tikTokArchiveProvider =
    StateNotifierProvider<TikTokArchiveNotifier, TikTokArchiveState>((ref) {
      final repo = ref.watch(tikTokArchiveRepositoryProvider);
      return TikTokArchiveNotifier(repo, ref);
    });

class TikTokArchiveNotifier extends StateNotifier<TikTokArchiveState> {
  final ITikTokArchiveRepository _repository;
  final Ref _ref;
  Timer? _extensionSyncTimeout;

  /// Set by [stopBatch]; the running batch loop checks it between items.
  bool _batchStopRequested = false;

  /// Stops queuing further items of the running batch. Downloads already
  /// handed to the engine keep going.
  void stopBatch() {
    if (state.isBatchDownloading) _batchStopRequested = true;
  }

  int _extensionSyncRequestId = 0;

  /// The run checking an account's unclassified favorites, if any (one at a time).
  TikTokAvailabilityVerifier? _verifier;
  Future<void> _unavailableCheck = Future<void>.value();

  /// The sync message as the sync wrote it, the one-line tally of the check, and
  /// what was shown: the tally is only re-appended while the message is still ours.
  String? _baseSyncMessage;
  String? _unavailableLine;
  String? _composedSyncMessage;

  @visibleForTesting
  Future<void> get debugUnavailableCheck => _unavailableCheck;

  @visibleForTesting
  Future<void> debugCheckUnavailable() =>
      _unavailableCheck = _checkUnavailable(_activeId);

  late final Future<void> initialized;

  /// False when the registry could not be loaded (or in showcase mode): one
  /// in-memory account reads the repository as is and cannot be managed.
  bool _registryAvailable = false;

  /// Only this account may recover memberships from an old install (null:
  /// nobody); kept in the registry so a deletion never passes it on.
  String? _legacyRecoveryAccountId;

  String get _activeId =>
      state.activeAccountId ?? TikTokAccountStore.legacyAccountId;

  /// Account each extension sync request was started for, by request id: a
  /// switch of the displayed account while the browser works, or a newer
  /// request, does not redirect an answer.
  final Map<int, String> _syncAccounts = {};

  /// The account an answer to [requestId] belongs to. An answer no request of
  /// ours asked for (the on-page sync card) belongs to the displayed account.
  String _syncTarget(int? requestId) =>
      (requestId == null ? null : _syncAccounts.remove(requestId)) ??
      _activeId;

  /// Why a sync from [sessionHandle] must not touch [accountId]: its TikTok
  /// session is another account's. A session without a known handle is accepted
  /// (old extensions send none); an account with no handle yet accepts any
  /// handle no other account owns.
  TikTokAccountMismatch? _mismatchFor(String accountId, String? sessionHandle) {
    final handle = normalizeTikTokHandle(sessionHandle);
    if (handle == null) return null;
    final account = state.accounts.where((a) => a.id == accountId).firstOrNull;
    if (account == null) return null;
    final mismatch = TikTokAccountMismatch(
      sessionHandle: handle,
      accountName: account.displayName,
    );
    if (account.handle != null) return account.handle == handle ? null : mismatch;
    return state.accounts.any((a) => a.handle == handle) ? mismatch : null;
  }

  /// Checks, without changing anything, that an answer to [requestId] comes
  /// from the TikTok session of the account the request was started for.
  /// Throws [TikTokAccountMismatch] otherwise.
  Future<void> checkSyncSession(int? requestId, String? sessionHandle) async {
    await initialized;
    final accountId = requestId == null
        ? _activeId
        : _syncAccounts[requestId] ?? _activeId;
    final mismatch = _mismatchFor(accountId, sessionHandle);
    if (mismatch != null) throw mismatch;
  }

  /// [checkSyncSession] for the answer being applied, then ties an account
  /// with no handle yet to the session's.
  Future<void> _checkSyncAccount(String accountId, String? sessionHandle) async {
    final mismatch = _mismatchFor(accountId, sessionHandle);
    if (mismatch != null) throw mismatch;
    await _rememberHandle(accountId, sessionHandle);
  }

  /// The repository of one account. Non-production repositories (tests,
  /// showcase) are single-account.
  /// shortcut: the `is` check keeps every existing fake working, upgrade if a
  /// multi-account fake is ever needed.
  ITikTokArchiveRepository _repoFor(String accountId) {
    final repository = _repository;
    if (repository is! TikTokArchiveRepositoryImpl) return repository;
    return repository.forAccount(
      accountId,
      recoverLegacy: accountId == _legacyRecoveryAccountId,
    );
  }

  AppLocalizations _l10n() {
    var code = 'fr';
    try {
      code = _ref.read(settingsProvider).locale;
    } catch (_) {
      // Settings not ready (tests): French, like the rest of the archive copy.
    }
    try {
      return lookupAppLocalizations(Locale(code));
    } catch (_) {
      return lookupAppLocalizations(const Locale('fr'));
    }
  }

  String _defaultAccountName(int number) {
    final l10n = _l10n();
    return number <= 1
        ? l10n.archiveAccountDefaultName
        : l10n.archiveAccountDefaultNameN(number);
  }

  Future<void> _loadAccounts() async {
    try {
      final registry = await _ref
          .read(tikTokAccountStoreProvider)
          .load(defaultName: _defaultAccountName(1));
      if (!mounted) return;
      _registryAvailable = true;
      _legacyRecoveryAccountId = registry.recoveryAccountId;
      state = state.copyWith(
        accounts: registry.accounts,
        activeAccountId: registry.activeId,
      );
    } catch (e) {
      if (!mounted) return;
      LoggerService.w('TikTok accounts unavailable, using one account: $e');
      _legacyRecoveryAccountId = TikTokAccountStore.legacyAccountId;
      state = state.copyWith(
        accounts: [
          TikTokArchiveAccount(
            id: TikTokAccountStore.legacyAccountId,
            displayName: _defaultAccountName(1),
          ),
        ],
        activeAccountId: TikTokAccountStore.legacyAccountId,
      );
    }
  }

  Future<void> _saveRegistry(
    List<TikTokArchiveAccount> accounts,
    String activeId,
  ) {
    return _ref
        .read(tikTokAccountStoreProvider)
        .save(
          TikTokAccountRegistry(
            activeId: activeId,
            accounts: accounts,
            recoveryAccountId: _legacyRecoveryAccountId,
          ),
        );
  }

  /// The catalog of [accountId]: the displayed one when it is the active
  /// account, else the saved one.
  Future<TikTokArchiveCatalog> _catalogOf(String accountId) async {
    if (accountId == _activeId && state.catalog != null) return state.catalog!;
    return await _repoFor(accountId).getCachedCatalog() ??
        TikTokArchiveCatalog.empty;
  }

  /// Videos saved for [accountId], for the delete confirmation.
  Future<int> videoCountOf(String accountId) async =>
      (await _catalogOf(accountId)).videos.length;

  /// Saves [catalog] to [accountId] and, only when that account is still the
  /// one on screen, shows it.
  Future<void> _commitCatalog(
    String accountId,
    TikTokArchiveCatalog catalog,
  ) async {
    if (accountId == _activeId) state = state.copyWith(catalog: catalog);
    await _repoFor(accountId).saveCatalog(catalog);
  }

  @visibleForTesting
  Future<void> debugCommitCatalog(String id, TikTokArchiveCatalog c) =>
      _commitCatalog(id, c);

  TikTokArchiveCatalog _prepareLoaded(TikTokArchiveCatalog cached) =>
      _repairSyncedCollections(_purgeUnavailable(cached));

  TikTokViewMode _viewModeFor(TikTokArchiveCatalog catalog) =>
      catalog.collections.any((c) => c.videoCount > 0)
      ? TikTokViewMode.collections
      : TikTokViewMode.hub;

  /// Shows [accountId] with its [catalog]: filters, selection and any pending
  /// import prompt belong to the previous account and are dropped.
  void _showAccount(
    List<TikTokArchiveAccount> accounts,
    String accountId,
    TikTokArchiveCatalog catalog,
  ) {
    state = state.copyWith(
      accounts: accounts,
      activeAccountId: accountId,
      catalog: catalog,
      filter: const TikTokArchiveFilter(),
      selectedIds: const {},
      viewMode: _viewModeFor(catalog),
      clearPendingImport: true,
    );
  }

  AccountEditResult? _nameProblem(String name, {String? exceptId}) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return AccountEditResult.emptyName;
    final taken = state.accounts.any(
      (a) =>
          a.id != exceptId &&
          a.displayName.trim().toLowerCase() == trimmed.toLowerCase(),
    );
    return taken ? AccountEditResult.duplicateName : null;
  }

  /// Creates an account, makes it the active one, and shows its empty list.
  Future<AccountEditResult> createAccount(String name, {String? handle}) async {
    if (!_registryAvailable) return AccountEditResult.unavailable;
    final problem = _nameProblem(name);
    if (problem != null) return problem;
    final account = TikTokArchiveAccount(
      id: TikTokAccountStore.newId(),
      displayName: name.trim(),
      handle: normalizeTikTokHandle(handle),
    );
    final accounts = [...state.accounts, account];
    await _saveRegistry(accounts, account.id);
    _showAccount(accounts, account.id, TikTokArchiveCatalog.empty);
    return AccountEditResult.ok;
  }

  Future<AccountEditResult> renameAccount(String id, String name) async {
    if (!_registryAvailable) return AccountEditResult.unavailable;
    if (!state.accounts.any((a) => a.id == id)) {
      return AccountEditResult.unknown;
    }
    final problem = _nameProblem(name, exceptId: id);
    if (problem != null) return problem;
    final accounts = [
      for (final a in state.accounts)
        a.id == id ? a.copyWith(displayName: name.trim()) : a,
    ];
    await _saveRegistry(accounts, _activeId);
    state = state.copyWith(accounts: accounts);
    return AccountEditResult.ok;
  }

  /// Detaches an account from its TikTok handle (wrongly tied by a first sync,
  /// or renamed on TikTok); the next sync or import ties it again.
  Future<AccountEditResult> forgetHandle(String id) async {
    if (!_registryAvailable) return AccountEditResult.unavailable;
    if (!state.accounts.any((a) => a.id == id)) {
      return AccountEditResult.unknown;
    }
    final accounts = [
      for (final a in state.accounts)
        a.id == id ? a.copyWith(clearHandle: true) : a,
    ];
    await _saveRegistry(accounts, _activeId);
    state = state.copyWith(accounts: accounts);
    return AccountEditResult.ok;
  }

  Future<TikTokArchiveCatalog> _loadForDisplay(String accountId) async {
    final cached = await _repoFor(accountId).getCachedCatalog();
    return cached == null ? TikTokArchiveCatalog.empty : _prepareLoaded(cached);
  }

  Future<void> switchAccount(String id) async {
    if (!_registryAvailable || id == _activeId) return;
    if (!state.accounts.any((a) => a.id == id)) return;
    final catalog = await _loadForDisplay(id);
    await _saveRegistry(state.accounts, id);
    _showAccount(state.accounts, id, catalog);
  }

  /// Permanently removes an account, its catalog and its backups.
  Future<AccountEditResult> deleteAccount(String id) async {
    if (!_registryAvailable) return AccountEditResult.unavailable;
    if (!state.accounts.any((a) => a.id == id)) {
      return AccountEditResult.unknown;
    }
    if (state.accounts.length <= 1) return AccountEditResult.lastAccount;
    final remaining = state.accounts.where((a) => a.id != id).toList();
    final wasActive = id == _activeId;
    final nextActive = wasActive ? remaining.first.id : _activeId;
    if (id == _legacyRecoveryAccountId) _legacyRecoveryAccountId = null;
    await _saveRegistry(remaining, nextActive);
    await _ref.read(tikTokAccountStoreProvider).deleteAccountFiles(id);
    if (wasActive) {
      _showAccount(remaining, nextActive, await _loadForDisplay(nextActive));
    } else {
      state = state.copyWith(accounts: remaining);
    }
    return AccountEditResult.ok;
  }

  TikTokArchiveNotifier(this._repository, this._ref)
    : super(const TikTokArchiveState()) {
    initialized = _init();
  }

  @override
  void dispose() {
    _extensionSyncTimeout?.cancel();
    _verifier?.stop();
    super.dispose();
  }

  Future<void> _init() async {
    if (_ref.read(showcaseModeProvider)) {
      state = state.copyWith(
        catalog: createShowcaseArchive(),
        viewMode: TikTokViewMode.list,
        accounts: const [
          TikTokArchiveAccount(id: 'showcase', displayName: 'TapLoad'),
        ],
        activeAccountId: 'showcase',
      );
      return;
    }
    state = state.copyWith(isLoading: true);
    try {
      final cacheService = _ref.read(tiktokVideoCacheServiceProvider);
      await cacheService.getCacheDirectory();
      await _loadAccounts();
      if (!mounted) return;

      final cached = await _repoFor(_activeId).getCachedCatalog();
      if (!mounted) return;
      if (cached != null && cached.videos.isNotEmpty) {
        final processed = _prepareLoaded(cached);
        if (processed != cached) {
          unawaited(_repoFor(_activeId).saveCatalog(processed));
        }
        state = state.copyWith(catalog: processed);
        final hasMapped = processed.collections.any((c) => c.videoCount > 0);
        if (hasMapped) {
          state = state.copyWith(
            isLoading: false,
            catalog: processed,
            viewMode: TikTokViewMode.collections,
          );
          return;
        }
      }

      // Auto-discover the typical export on a first run. Only for a lone
      // account with no known handle and no videos: with several accounts the
      // export owner is unknown, and an account with videos is never merged
      // into silently.
      final defaultPath = _ref.read(tikTokAutoDiscoveryPathProvider);
      if (defaultPath != null &&
          state.accounts.length == 1 &&
          state.activeAccount?.handle == null &&
          (cached == null || cached.videos.isEmpty) &&
          File(defaultPath).existsSync()) {
        await _runImport(_activeId, defaultPath, announce: false);
        return;
      }

      state = state.copyWith(isLoading: false);
    } catch (e, st) {
      LoggerService.e('Error initializing TikTokArchiveNotifier: $e', e, st);
      if (mounted) {
        state = state.copyWith(isLoading: false, errorMessage: e.toString());
      }
    }
  }

  /// Recounts every collection from [videos], using the same membership rules
  /// as the collection filter so a card never disagrees with its own list.
  /// The virtual "Favoris non classés" / "Vidéos Likées" collections have no
  /// ids and their videos carry no collection name, so they need dedicated
  /// rules (counting by name would always give 0).
  @visibleForTesting
  static List<TikTokCollectionItem> recountCollections(
    List<TikTokArchiveItem> videos,
    List<TikTokCollectionItem> collections,
  ) {
    return collections
        .map((col) {
          final int count;
          if (col.name == 'Vidéos Likées') {
            count = videos.where((v) => v.isLiked).length;
          } else if (col.name == 'Favoris non classés') {
            count = videos
                .where(
                  (v) =>
                      v.isFavorite &&
                      v.collectionIds.isEmpty &&
                      (v.collectionName == null ||
                          v.collectionName == 'Vidéos Likées' ||
                          v.collectionName == 'Favoris non classés'),
                )
                .length;
          } else if (col.id != null && col.id!.isNotEmpty) {
            count = videos.where((v) => v.collectionIds.contains(col.id)).length;
          } else {
            count = videos
                .where((v) => v.collectionName?.split(' · ').contains(col.name) ?? false)
                .length;
          }
          return col.copyWith(videoCount: count);
        })
        .toList(growable: false);
  }

  TikTokArchiveCatalog _purgeUnavailable(TikTokArchiveCatalog catalog) {
    final unavailableIds =
        _ref.read(tiktokUnavailableIdsProvider).valueOrNull ??
        _ref.read(tiktokVideoCacheServiceProvider).unavailableIds;
    if (unavailableIds.isEmpty) return catalog;

    final remainingVideos = catalog.videos
        .where((v) => !unavailableIds.contains(v.id))
        .toList(growable: false);

    if (remainingVideos.length == catalog.videos.length) {
      return catalog;
    }

    final updatedCollections = recountCollections(
      remainingVideos,
      catalog.collections,
    );

    return catalog.copyWith(
      videos: remainingVideos,
      collections: updatedCollections,
      totalFavorites: remainingVideos.where((v) => v.isFavorite).length,
      totalLikes: remainingVideos.where((v) => v.isLiked).length,
    );
  }

  TikTokArchiveCatalog _repairSyncedCollections(TikTokArchiveCatalog catalog) {
    var changed = false;
    final updatedCollections = catalog.collections
        .map((col) {
          if (col.syncError == 'count_mismatch' ||
              (col.syncComplete == false &&
                  col.syncError == null &&
                  col.videoCount > 0)) {
            changed = true;
            return TikTokCollectionItem(
              id: col.id,
              name: col.name,
              coverUrl: col.coverUrl,
              date: col.date,
              videoCount: col.videoCount,
              declaredTotal: col.declaredTotal,
              heuristicCount: col.heuristicCount,
              syncComplete: true,
              syncError: null,
            );
          }
          return col;
        })
        .toList(growable: false);
    if (!changed) return catalog;
    return catalog.copyWith(collections: updatedCollections);
  }

  Future<void> purgeUnavailableVideos() async {
    if (_ref.read(showcaseModeProvider)) return;
    final accountId = _activeId;
    final current = state.catalog;
    if (current == null) return;
    final cleaned = _purgeUnavailable(current);
    if (cleaned.videos.length != current.videos.length) {
      await _commitCatalog(accountId, cleaned);
      LoggerService.i(
        'Purged ${current.videos.length - cleaned.videos.length} unavailable videos from TikTok catalog.',
      );
    }
  }

  void setViewMode(TikTokViewMode mode) {
    state = state.copyWith(viewMode: mode);
  }

  /// [announce] false keeps the import silent (startup discovery): no summary
  /// and no extension sync until the user asks for one.
  Future<void> importFromPath(String filePath, {bool announce = true}) async {
    if (_ref.read(showcaseModeProvider)) return;
    // Without a usable registry there is a single account: nothing to ask.
    if (!_registryAvailable) {
      return _runImport(_activeId, filePath, announce: announce);
    }
    state = state.copyWith(isLoading: true, errorMessage: null);
    String? handle;
    try {
      handle = await TikTokArchiveParser.readHandleFromFile(filePath);
    } catch (e) {
      // An unreadable file fails with its own message in the import itself.
      LoggerService.w('Could not read the TikTok handle from $filePath: $e');
    }
    switch (routeImport(accounts: state.accounts, handle: handle)) {
      case UseAccount(:final accountId):
        await _runImport(
          accountId,
          filePath,
          announce: announce,
          handle: handle,
        );
      case CreateAccount():
        final created = await createAccount(
          handle ?? _defaultAccountName(1),
          handle: handle,
        );
        if (created == AccountEditResult.ok) {
          await _runImport(_activeId, filePath, announce: announce);
        } else {
          state = state.copyWith(isLoading: false);
        }
      case AskAccount():
        // A silent import (startup) never asks: it does nothing instead.
        state = announce
            ? state.copyWith(
                isLoading: false,
                pendingImport: PendingImport(
                  path: filePath,
                  handle: handle,
                  announce: announce,
                ),
              )
            : state.copyWith(isLoading: false);
    }
  }

  /// Answers the "which account?" prompt with an existing account or a new
  /// one. A refused new name keeps the prompt open.
  Future<AccountEditResult> resolvePendingImport({
    String? accountId,
    String? newAccountName,
  }) async {
    final pending = state.pendingImport;
    if (pending == null) return AccountEditResult.unknown;
    if (accountId != null) {
      if (!state.accounts.any((a) => a.id == accountId)) {
        return AccountEditResult.unknown;
      }
      // The user picked it on purpose: show it, like any account switch.
      await switchAccount(accountId);
    } else {
      final created = await createAccount(
        newAccountName ?? '',
        handle: pending.handle,
      );
      if (created != AccountEditResult.ok) return created;
    }
    state = state.copyWith(clearPendingImport: true);
    await _runImport(
      _activeId,
      pending.path,
      announce: pending.announce,
      handle: pending.handle,
      // The user said this file is that account's: its handle is the truth now.
      replaceHandle: true,
    );
    return AccountEditResult.ok;
  }

  void cancelPendingImport() {
    state = state.copyWith(clearPendingImport: true);
  }

  /// Imports [filePath] into [accountId], which is fixed for the whole run: a
  /// switch of the displayed account meanwhile does not redirect it.
  Future<void> _runImport(
    String accountId,
    String filePath, {
    required bool announce,
    String? handle,
    bool replaceHandle = false,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final rawCatalog = await _repoFor(accountId).importFromFile(filePath);
      final catalog = _purgeUnavailable(rawCatalog);
      if (catalog.videos.length != rawCatalog.videos.length) {
        unawaited(_repoFor(accountId).saveCatalog(catalog));
      }
      state = accountId == _activeId
          ? state.copyWith(
              isLoading: false,
              catalog: catalog,
              selectedIds: {},
              viewMode: TikTokViewMode.collections,
            )
          : state.copyWith(isLoading: false);
      await _rememberHandle(accountId, handle, replace: replaceHandle);
      if (announce) _reportImport(catalog, accountId);
    } catch (e, st) {
      LoggerService.e(
        'Failed to import TikTok archive from $filePath: $e',
        e,
        st,
      );
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Échec de l\'importation: $e',
      );
    }
  }

  /// Stores [handle] on an account that has none (or, with [replace], whose
  /// TikTok handle changed), so the next export of that TikTok account is
  /// recognised without asking.
  Future<void> _rememberHandle(
    String accountId,
    String? handle, {
    bool replace = false,
  }) async {
    final normalized = normalizeTikTokHandle(handle);
    if (normalized == null) return;
    final account = state.accounts.where((a) => a.id == accountId).firstOrNull;
    if (account == null || (account.handle != null && !replace)) return;
    if (state.accounts.any((a) => a.handle == normalized)) return;
    final accounts = [
      for (final a in state.accounts)
        a.id == accountId ? a.copyWith(handle: normalized) : a,
    ];
    if (_registryAvailable) await _saveRegistry(accounts, _activeId);
    state = state.copyWith(accounts: accounts);
  }

  /// "N favoris classés dans X/Y collections · M non classés", or null before
  /// any catalog exists.
  String? get classificationSummary {
    final catalog = state.catalog;
    return catalog == null
        ? null
        : TikTokClassificationReport.fromCatalog(catalog).summary();
  }

  /// Says what the import classified and why the rest is not. The export has
  /// no collection membership, so when favorites remain unfiled the extension
  /// sync starts by itself; without an extension the message says what to do.
  void _reportImport(TikTokArchiveCatalog catalog, String accountId) {
    final report = TikTokClassificationReport.fromCatalog(catalog);
    final accountName = state.accounts.length > 1
        ? state.accounts.where((a) => a.id == accountId).firstOrNull
        : null;
    final where = accountName == null
        ? ''
        : ' dans « ${accountName.displayName} »';
    final summary =
        'Import terminé$where : ${report.videos} vidéos, ${report.summary()}.';
    // The sync works on the displayed account: not after an import elsewhere.
    if (!report.needsSync || accountId != _activeId) {
      state = state.copyWith(
        syncStatus: TikTokSyncStatus.complete,
        syncMessage: summary,
      );
      return;
    }
    const why =
        ' Le JSON TikTok ne dit pas dans quelle collection se trouve un favori : '
        'seule ta session TikTok connectée le sait.';
    try {
      triggerExtensionSync(
        offlineNotice:
            '$summary$why Ouvre TikTok dans ton navigateur avec l’extension, puis appuie sur Synchroniser.',
      );
    } catch (e) {
      LoggerService.w('Automatic TikTok sync after import not started: $e');
      state = state.copyWith(
        syncStatus: TikTokSyncStatus.partial,
        syncMessage: '$summary$why',
      );
    }
  }

  Future<void> pickAndImportFile() async {
    if (_ref.read(showcaseModeProvider)) return;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        dialogTitle: 'Sélectionner l\'export JSON TikTok',
      );

      if (result != null && result.files.single.path != null) {
        await importFromPath(result.files.single.path!);
      }
    } catch (e) {
      state = state.copyWith(errorMessage: 'Sélection annulée ou invalide: $e');
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(
      filter: state.filter.copyWith(searchQuery: query.trim()),
    );
  }

  void selectYear(int? year) {
    state = state.copyWith(
      filter: state.filter.copyWith(selectedYear: () => year),
    );
  }

  void selectCollection(String? collectionName) {
    state = state.copyWith(
      filter: state.filter.copyWith(selectedCollection: () => collectionName),
    );
  }

  void setStatusFilter(TikTokStatusFilter status) {
    state = state.copyWith(filter: state.filter.copyWith(statusFilter: status));
  }

  void setShowSounds(bool showSounds) {
    state = state.copyWith(
      filter: state.filter.copyWith(showSounds: showSounds),
    );
  }

  void toggleSelection(String id) {
    final updated = Set<String>.from(state.selectedIds);
    if (updated.contains(id)) {
      updated.remove(id);
    } else {
      updated.add(id);
    }
    state = state.copyWith(selectedIds: updated);
  }

  void selectAll(List<TikTokArchiveItem> items) {
    final updated = Set<String>.from(state.selectedIds);
    for (final item in items) {
      updated.add(item.id);
    }
    state = state.copyWith(selectedIds: updated);
  }

  void clearSelection() {
    state = state.copyWith(selectedIds: const {});
  }

  void resetFilters() {
    state = state.copyWith(
      filter: const TikTokArchiveFilter(),
      selectedIds: const {},
    );
  }

  /// Saves every verified browser membership, even from partial snapshots.
  ///
  /// With [verifyUnavailable], the account's still-unclassified favorites are
  /// then probed in the background and the ones gone from TikTok are removed.
  Future<int> applyCollectionSync(
    List<TikTokCollectionSnapshot> snapshots, {
    required bool collectionListComplete,
    String? accountHandle,
    int? requestId,
    bool verifyUnavailable = false,
  }) async {
    await initialized;
    final accountId = _syncTarget(requestId);
    await _checkSyncAccount(accountId, accountHandle);
    final catalog = await _catalogOf(accountId);
    final result = await compute(_reconcileCollectionSyncInBackground, {
      'catalog': catalog.toJson(),
      'snapshots': snapshots.map((snapshot) => snapshot.toJson()).toList(),
      'collectionListComplete': collectionListComplete,
    });
    final updatedCatalog = TikTokArchiveCatalog.fromJson(
      Map<String, dynamic>.from(result['catalog'] as Map),
    );
    await _commitCatalog(accountId, updatedCatalog);
    if (verifyUnavailable) _unavailableCheck = _checkUnavailable(accountId);
    return result['incompleteCollections'] as int? ?? 0;
  }

  /// Probes [accountId]'s favorites that no collection holds and removes the
  /// ones TikTok says are deleted or private from that account's catalog (never
  /// from another account's, and never their downloaded files). Confirmed ids
  /// go to the shared unavailable cache; [_purgeUnavailable] does the removal.
  Future<void> _checkUnavailable(String accountId) async {
    _verifier?.stop();
    final verifier = _ref.read(tiktokAvailabilityVerifierFactoryProvider)();
    _verifier = verifier;
    _unavailableLine = null;
    final service = _ref.read(tiktokVideoCacheServiceProvider);
    final l10n = _l10n();
    try {
      await service.ensureLoaded();
      await _purgeKnownUnavailable(accountId);
      final catalog = await _catalogOf(accountId);
      final targets = [
        for (final v in catalog.videos)
          if (v.isFavorite &&
              v.collectionIds.isEmpty &&
              !service.isUnavailable(v.id))
            (id: v.id, url: v.url),
      ];
      if (targets.isEmpty || verifier.stopped || !mounted) return;
      final result = await verifier.run(
        targets,
        onFound: (found) async {
          await service.recordUnavailableBatch(found);
          // Let the unavailable-ids provider (read by _purgeUnavailable) catch up.
          await Future<void>.delayed(Duration.zero);
          if (!mounted) return;
          await _purgeKnownUnavailable(accountId);
        },
        onProgress: (progress) {
          if (!mounted || !identical(_verifier, verifier)) return;
          _setUnavailableLine(
            _unavailableLineOf(
              l10n,
              deleted: progress.deleted,
              privates: progress.private,
              checking: (progress.checked, progress.total),
            ),
          );
        },
      );
      if (!mounted || verifier.stopped) return;
      _setUnavailableLine(
        _unavailableLineOf(
          l10n,
          deleted: result.deleted,
          privates: result.private,
        ),
      );
    } catch (e, st) {
      LoggerService.e('TikTok unavailable check failed: $e', e, st);
    } finally {
      if (identical(_verifier, verifier)) _verifier = null;
    }
  }

  Future<void> _purgeKnownUnavailable(String accountId) async {
    final current = await _catalogOf(accountId);
    final purged = _purgeUnavailable(current);
    if (purged != current) await _commitCatalog(accountId, purged);
  }

  /// "Vérification 3/9 · 2 introuvables (1 supprimée, 1 privée)": the part
  /// before the dot only while checking, nothing at all when nothing is found.
  String? _unavailableLineOf(
    AppLocalizations l10n, {
    required int deleted,
    required int privates,
    (int, int)? checking,
  }) {
    final gone = deleted + privates;
    final parts = [
      if (checking != null)
        l10n.archiveUnavailableChecking(checking.$1, checking.$2),
      if (gone > 0)
        '${l10n.archiveUnavailableTotal(gone)} (${[if (deleted > 0) l10n.archiveUnavailableDeleted(deleted), if (privates > 0) l10n.archiveUnavailablePrivate(privates)].join(', ')})',
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  /// First, not last: the designs cut a long sync message to one line, and the
  /// tally is what the user is waiting for.
  String _withLine(String message, String? line) =>
      line == null ? message : '$line. $message';

  void _setUnavailableLine(String? line) {
    _unavailableLine = line;
    final base = _baseSyncMessage;
    if (base == null || state.syncMessage != _composedSyncMessage) return;
    _composedSyncMessage = _withLine(base, line);
    state = state.copyWith(syncMessage: _composedSyncMessage);
  }

  /// Imports an old name-to-ID mapping as suggestions because it has no completeness proof.
  Future<void> updateCollectionMapping(
    Map<String, List<String>> mapping, {
    Map<String, int>? collectionTotals,
    int? requestId,
  }) async {
    await initialized;
    final accountId = _syncTarget(requestId);
    final catalog = await _catalogOf(accountId);
    final result = await compute(_mutateCollectionCatalogInBackground, {
      'operation': 'add_mapping_suggestions',
      'catalog': catalog.toJson(),
      'mapping': mapping,
      'collectionTotals': collectionTotals,
    });
    final updatedCatalog = TikTokArchiveCatalog.fromJson(
      Map<String, dynamic>.from(result['catalog'] as Map),
    );
    await _commitCatalog(accountId, updatedCatalog);
  }

  /// Applies only the suggestions selected by the user in the grouped review.
  Future<void> applyCollectionSuggestions(Set<String> suggestionKeys) async {
    await initialized;
    final accountId = _activeId;
    final catalog = await _catalogOf(accountId);
    final result = await compute(_mutateCollectionCatalogInBackground, {
      'operation': 'apply_suggestions',
      'catalog': catalog.toJson(),
      'suggestionKeys': suggestionKeys.toList(growable: false),
    });
    final updatedCatalog = TikTokArchiveCatalog.fromJson(
      Map<String, dynamic>.from(result['catalog'] as Map),
    );
    await _commitCatalog(accountId, updatedCatalog);
  }

  /// Resets a collection's confirmed memberships to unclassified favorites.
  Future<void> resetCollectionToUnclassified(String collectionKey) async {
    await initialized;
    final accountId = _activeId;
    final catalog = state.catalog;
    if (catalog == null) return;
    final result = await compute(_mutateCollectionCatalogInBackground, {
      'operation': 'reset_collection',
      'catalog': catalog.toJson(),
      'collectionKey': collectionKey,
    });
    final updatedCatalog = TikTokArchiveCatalog.fromJson(
      Map<String, dynamic>.from(result['catalog'] as Map),
    );
    await _commitCatalog(accountId, updatedCatalog);
    LoggerService.i(
      'Reset collection "$collectionKey" to unclassified favorites',
    );
  }

  /// Permanently deletes a collection from the catalog.
  /// Videos are preserved but no longer assigned to this collection.
  Future<void> deleteCollection(String collectionKey) async {
    await initialized;
    final accountId = _activeId;
    final catalog = state.catalog;
    if (catalog == null) return;
    final result = await compute(_mutateCollectionCatalogInBackground, {
      'operation': 'delete_collection',
      'catalog': catalog.toJson(),
      'collectionKey': collectionKey,
    });
    final updatedCatalog = TikTokArchiveCatalog.fromJson(
      Map<String, dynamic>.from(result['catalog'] as Map),
    );
    final isSelected =
        accountId == _activeId &&
        state.filter.selectedCollection == collectionKey;
    if (isSelected) {
      state = state.copyWith(
        filter: state.filter.copyWith(selectedCollection: () => null),
      );
    }
    await _commitCatalog(accountId, updatedCatalog);
    LoggerService.i('Deleted collection "$collectionKey" permanently');
  }

  /// What [purgeCollections] would remove, for the confirmation dialog.
  ({int videos, int keptShared, int files}) purgePreview(
    Set<String> collectionKeys,
  ) {
    final catalog = state.catalog;
    if (catalog == null) return (videos: 0, keptShared: 0, files: 0);
    final result = const TikTokCollectionReconciliationService()
        .purgeCollections(catalog, collectionKeys);
    return (
      videos: result.removedVideoIds.length,
      keptShared: result.keptSharedCount,
      files: _libraryRowsFor(catalog, result.removedVideoIds).length,
    );
  }

  /// Deletes the collections, the videos that only they contained, and those
  /// videos' downloaded files (permanently). Videos shared with a kept
  /// collection stay, so "download all" never brings the purged ones back.
  Future<({int videosRemoved, int filesDeleted, int keptShared})>
  purgeCollections(Set<String> collectionKeys) async {
    await initialized;
    final accountId = _activeId;
    final catalog = state.catalog;
    if (catalog == null || collectionKeys.isEmpty) {
      return (videosRemoved: 0, filesDeleted: 0, keptShared: 0);
    }
    final result = await compute(_purgeCollectionsInBackground, {
      'catalog': catalog.toJson(),
      'keys': collectionKeys.toList(),
    });
    final updatedCatalog = TikTokArchiveCatalog.fromJson(
      Map<String, dynamic>.from(result['catalog'] as Map),
    );
    final removedIds = (result['removed'] as List).cast<String>().toSet();
    final rows = _ref.read(showcaseModeProvider)
        ? const <String>[]
        : _libraryRowsFor(catalog, removedIds);
    if (rows.isNotEmpty) {
      await _ref.read(downloadListProvider.notifier).deleteDownloads(rows);
    }
    final selected = state.filter.selectedCollection;
    if (accountId == _activeId &&
        selected != null &&
        collectionKeys.contains(selected)) {
      state = state.copyWith(
        filter: state.filter.copyWith(selectedCollection: () => null),
      );
    }
    await _commitCatalog(accountId, updatedCatalog);
    LoggerService.i(
      'Purged ${collectionKeys.length} collections: '
      '${removedIds.length} videos, ${rows.length} files',
    );
    return (
      videosRemoved: removedIds.length,
      filesDeleted: rows.length,
      keptShared: result['kept'] as int,
    );
  }

  /// Library rows downloaded from one of [videoIds]: by the exact URL the
  /// batch download used, by the video id in the URL, or by the `[id]` yt-dlp
  /// puts in the file name (re-imported files).
  List<String> _libraryRowsFor(
    TikTokArchiveCatalog catalog,
    Set<String> videoIds,
  ) {
    if (videoIds.isEmpty) return const [];
    final urls = {
      for (final video in catalog.videos)
        if (videoIds.contains(video.id)) TikTokVideoUrl.forDownload(video.url),
    };
    final items = _ref.read(downloadListProvider).valueOrNull ?? const [];
    return [
      for (final item in items)
        if (urls.contains(TikTokVideoUrl.forDownload(item.request.url)) ||
            videoIds.contains(
              TikTokVideoUrl.extractVideoId(item.request.url) ??
                  DownloadFileResolver.extractBracketId(item.filePath),
            ))
          item.id,
    ];
  }

  /// Trigger collection synchronization from a connected browser extension.
  /// Pending state ends only when the extension returns data or the request times out.
  ///
  /// With [offlineNotice], no connected extension is not an error: the notice
  /// is shown as a partial result instead of a failure.
  void triggerExtensionSync({String? offlineNotice}) {
    if (_ref.read(showcaseModeProvider)) return;
    final requestId = ++_extensionSyncRequestId;
    _syncAccounts[requestId] = _activeId;
    _extensionSyncTimeout?.cancel();
    state = state.copyWith(
      syncStatus: TikTokSyncStatus.waiting,
      clearSyncMessage: true,
    );

    final sentCount = _ref
        .read(localServerServiceProvider)
        .requestTikTokCollectionsSync(requestId: requestId);
    if (sentCount == 0) {
      if (offlineNotice != null) {
        setExtensionSyncResult(ok: true, partial: true, message: offlineNotice);
        return;
      }
      setExtensionSyncResult(
        ok: false,
        message: 'Aucune extension TapLoad n’est connectée.',
      );
      return;
    }

    _extensionSyncTimeout = Timer(const Duration(minutes: 15), () {
      if (requestId == _extensionSyncRequestId &&
          state.syncStatus == TikTokSyncStatus.waiting) {
        setExtensionSyncResult(
          ok: false,
          message:
              'La synchronisation prend trop de temps. Les données déjà enregistrées sont conservées.',
        );
      }
    });
  }

  void setExtensionSyncResult({
    required bool ok,
    required String message,
    bool partial = false,
  }) {
    _extensionSyncTimeout?.cancel();
    _extensionSyncTimeout = null;
    _syncAccounts.remove(_extensionSyncRequestId);
    _extensionSyncRequestId++;
    final line = ok ? _unavailableLine : null;
    _baseSyncMessage = ok ? message : null;
    _composedSyncMessage = _withLine(message, line);
    state = state.copyWith(
      syncStatus: !ok
          ? TikTokSyncStatus.failed
          : partial
          ? TikTokSyncStatus.partial
          : TikTokSyncStatus.complete,
      syncMessage: _composedSyncMessage,
    );
  }

  /// Import a custom JSON mapping file mapping { "Collection Name": ["videoId1", "videoId2"] }
  Future<void> importCollectionsMappingFromFile() async {
    if (_ref.read(showcaseModeProvider)) return;
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (result == null || result.files.single.path == null) return;
      final file = File(result.files.single.path!);
      final content = await file.readAsString();
      final decoded = jsonDecode(content);
      if (decoded is Map) {
        final mapping = <String, List<String>>{};
        for (final entry in decoded.entries) {
          if (entry.value is List) {
            mapping[entry.key.toString()] = (entry.value as List)
                .map((e) => e.toString())
                .toList();
          }
        }
        await updateCollectionMapping(mapping);
      } else {
        state = state.copyWith(
          errorMessage:
              'Format JSON invalide (un objet JSON "Nom": ["id1", "id2"] est requis)',
        );
      }
    } catch (e) {
      state = state.copyWith(errorMessage: 'Erreur import mapping JSON: $e');
    }
  }

  /// Clears the video cache directory
  Future<void> clearVideoCache() async {
    if (_ref.read(showcaseModeProvider)) return;
    await _ref.read(tiktokPreloadControllerProvider).clearCache();
  }

  /// Download selected items via Downloader repository with rate-limiting delay
  Future<void> downloadSelected({bool audioOnly = false}) async {
    if (_ref.read(showcaseModeProvider)) return;
    final catalog = state.catalog;
    if (catalog == null || state.selectedIds.isEmpty) return;

    final targetItems = catalog.videos
        .where((v) => state.selectedIds.contains(v.id))
        .toList();
    await _enqueueBatch(targetItems, audioOnly: audioOnly);
  }

  /// Download first N items from currently visible filtered list
  Future<void> downloadBatch(
    List<TikTokArchiveItem> items, {
    int limit = 50,
    bool audioOnly = false,
  }) async {
    final toDownload = items.take(limit).toList();
    if (_ref.read(showcaseModeProvider)) return;
    await _enqueueBatch(toDownload, audioOnly: audioOnly);
  }

  /// Download all 308 sounds in audio-only MP3 format
  Future<void> downloadSounds(
    List<TikTokSoundItem> sounds, {
    int limit = 50,
  }) async {
    final toDownload = sounds.take(limit).toList();
    if (_ref.read(showcaseModeProvider)) return;
    if (toDownload.isEmpty) return;

    state = state.copyWith(
      isBatchDownloading: true,
      batchTotalCount: toDownload.length,
      batchCompletedCount: 0,
    );
    _batchStopRequested = false;

    try {
      final downloader = _ref.read(downloadListProvider.notifier);
      for (int i = 0; i < toDownload.length; i++) {
        if (_batchStopRequested) break;
        final sound = toDownload[i];
        await downloader.startDownload(
          sound.url,
          audioOnly: true,
          organizeBySite: true,
          startImmediately: true,
        );
        state = state.copyWith(batchCompletedCount: i + 1);
        await Future.delayed(const Duration(milliseconds: 300));
      }
    } finally {
      _batchStopRequested = false;
      state = state.copyWith(isBatchDownloading: false);
    }
  }

  Future<void> _enqueueBatch(
    List<TikTokArchiveItem> items, {
    bool audioOnly = false,
  }) async {
    final accountId = _activeId;
    final cacheService = _ref.read(tiktokVideoCacheServiceProvider);
    await cacheService.getCacheDirectory();

    // 1. Immediately drop all videos confirmed dead or private
    final toProcess = items
        .where((item) => !cacheService.isUnavailable(item.id))
        .toList(growable: false);
    if (toProcess.isEmpty) return;

    state = state.copyWith(
      isBatchDownloading: true,
      batchTotalCount: toProcess.length,
      batchCompletedCount: 0,
      batchSkippedCount: 0,
    );
    _batchStopRequested = false;

    int skippedCount = 0;

    try {
      final downloader = _ref.read(downloadListProvider.notifier);
      for (int i = 0; i < toProcess.length; i++) {
        if (_batchStopRequested) break;
        final item = toProcess[i];
        if (cacheService.isUnavailable(item.id)) {
          skippedCount++;
          state = state.copyWith(
            batchCompletedCount: i + 1,
            batchSkippedCount: skippedCount,
          );
          continue;
        }

        // Fast probe: check if video is deleted or private before handing to yt-dlp
        final isAvailable = await cacheService.checkAvailability(
          item.id,
          url: item.url,
        );
        if (!isAvailable) {
          skippedCount++;
          state = state.copyWith(
            batchCompletedCount: i + 1,
            batchSkippedCount: skippedCount,
          );
          continue;
        }

        await downloader.startDownload(
          TikTokVideoUrl.forDownload(item.url),
          audioOnly: audioOnly,
          organizeBySite: true,
          startImmediately: true,
        );
        state = state.copyWith(batchCompletedCount: i + 1);
        // Discrete throttle between downloads to respect network & engine stability
        await Future.delayed(const Duration(milliseconds: 200));
      }
    } finally {
      _batchStopRequested = false;
      state = state.copyWith(isBatchDownloading: false);
      // Only while the account the batch started on is still on screen.
      if (skippedCount > 0 && accountId == _activeId) {
        final catalog = state.catalog;
        if (catalog != null) {
          final purged = _purgeUnavailable(catalog);
          if (purged != catalog) unawaited(_commitCatalog(accountId, purged));
        }
      }
    }
  }

  Future<void> clearCatalog() async {
    await _repoFor(_activeId).clearCatalog();
    state = TikTokArchiveState(
      accounts: state.accounts,
      activeAccountId: state.activeAccountId,
    );
  }
}

Map<String, dynamic> _reconcileCollectionSyncInBackground(
  Map<String, dynamic> arguments,
) {
  final catalog = TikTokArchiveCatalog.fromJson(
    Map<String, dynamic>.from(arguments['catalog'] as Map),
  );
  final snapshots = (arguments['snapshots'] as List<dynamic>)
      .map(
        (item) => TikTokCollectionSnapshot.fromJson(
          Map<String, dynamic>.from(item as Map),
        ),
      )
      .toList();
  final result = const TikTokCollectionReconciliationService().applySnapshots(
    catalog,
    snapshots,
    collectionListComplete:
        arguments['collectionListComplete'] as bool? ?? false,
  );
  return {
    'catalog': result.catalog.toJson(),
    'updatedCollections': result.updatedCollections,
    'incompleteCollections': result.incompleteCollections,
  };
}

Map<String, dynamic> _purgeCollectionsInBackground(
  Map<String, dynamic> arguments,
) {
  final catalog = TikTokArchiveCatalog.fromJson(
    Map<String, dynamic>.from(arguments['catalog'] as Map),
  );
  final result = const TikTokCollectionReconciliationService().purgeCollections(
    catalog,
    (arguments['keys'] as List).cast<String>().toSet(),
  );
  return {
    'catalog': result.catalog.toJson(),
    'removed': result.removedVideoIds.toList(),
    'kept': result.keptSharedCount,
  };
}

Map<String, dynamic> _mutateCollectionCatalogInBackground(
  Map<String, dynamic> arguments,
) {
  final catalog = TikTokArchiveCatalog.fromJson(
    Map<String, dynamic>.from(arguments['catalog'] as Map),
  );
  const service = TikTokCollectionReconciliationService();
  final operation = arguments['operation'];
  late final TikTokArchiveCatalog updatedCatalog;

  if (operation == 'add_mapping_suggestions') {
    final rawMapping = arguments['mapping'] as Map;
    final mapping = <String, List<String>>{};
    for (final entry in rawMapping.entries) {
      if (entry.value is List) {
        mapping[entry.key.toString()] = (entry.value as List)
            .map((value) => value.toString())
            .toList(growable: false);
      }
    }
    final rawTotals = arguments['collectionTotals'];
    final totals = <String, int>{};
    if (rawTotals is Map) {
      for (final entry in rawTotals.entries) {
        final value = entry.value;
        if (value is num) {
          totals[entry.key.toString()] = value.toInt();
        }
      }
    }
    updatedCatalog = service.addMappingSuggestions(
      catalog,
      mapping,
      declaredTotals: totals,
    );
  } else if (operation == 'apply_suggestions') {
    final keys = (arguments['suggestionKeys'] as List<dynamic>? ?? const [])
        .map((value) => value.toString())
        .toSet();
    updatedCatalog = service.applySuggestions(catalog, keys);
  } else if (operation == 'reset_collection') {
    updatedCatalog = service.resetCollection(
      catalog,
      arguments['collectionKey'] as String? ?? '',
    );
  } else if (operation == 'delete_collection') {
    updatedCatalog = service.deleteCollection(
      catalog,
      arguments['collectionKey'] as String? ?? '',
    );
  } else {
    throw ArgumentError.value(
      operation,
      'operation',
      'Unknown collection mutation',
    );
  }

  return {'catalog': updatedCatalog.toJson()};
}

/// Selector provider returning filtered videos based on active filter.
final filteredTikTokVideosProvider = Provider<List<TikTokArchiveItem>>((ref) {
  final state = ref.watch(tikTokArchiveProvider);
  final catalog = state.catalog;
  if (catalog == null) return const [];

  final unavailableIds =
      ref.watch(tiktokUnavailableIdsProvider).valueOrNull ??
      ref.watch(tiktokVideoCacheServiceProvider).unavailableIds;

  final filter = state.filter;
  return catalog.videos.where((v) {
    // 0. Exclude unavailable or deleted TikTok videos
    if (unavailableIds.contains(v.id)) {
      return false;
    }

    // 1. Filter by Year
    if (filter.selectedYear != null && v.date.year != filter.selectedYear) {
      return false;
    }

    // 2. Filter by Collection
    if (filter.selectedCollection != null) {
      if (filter.selectedCollection == 'Vidéos Likées') {
        if (!v.isLiked) return false;
      } else if (filter.selectedCollection == 'Favoris non classés') {
        if (!v.isFavorite ||
            v.collectionIds.isNotEmpty ||
            (v.collectionName != null &&
                v.collectionName != 'Vidéos Likées' &&
                v.collectionName != 'Favoris non classés')) {
          return false;
        }
      } else {
        final selectedCollection = catalog.collections
            .where(
              (collection) =>
                  collection.id == filter.selectedCollection ||
                  (collection.id == null &&
                      collection.name == filter.selectedCollection),
            )
            .firstOrNull;
        final matchesById =
            selectedCollection?.id != null &&
            v.collectionIds.contains(selectedCollection!.id);
        final matchesByName =
            v.collectionName
                ?.split(' · ')
                .contains(
                  selectedCollection?.name ?? filter.selectedCollection,
                ) ??
            false;
        if (!matchesById && !matchesByName) return false;
      }
    }

    // 3. Filter by Status (Favorites vs Likes)
    if (filter.statusFilter == TikTokStatusFilter.favoritesOnly &&
        !v.isFavorite) {
      return false;
    }
    if (filter.statusFilter == TikTokStatusFilter.likesOnly && !v.isLiked) {
      return false;
    }

    // 4. Filter by Search Query
    if (filter.searchQuery.isNotEmpty) {
      final query = filter.searchQuery.toLowerCase();
      final matchesId = v.id.contains(query);
      final matchesCollection =
          v.collectionName?.toLowerCase().contains(query) ?? false;
      if (!matchesId && !matchesCollection) {
        return false;
      }
    }

    return true;
  }).toList();
});
