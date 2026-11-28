import '../../domain/entities/tiktok_archive_account.dart';

/// Where an imported export belongs.
sealed class TikTokImportRoute {
  const TikTokImportRoute();
}

/// The export's handle matches this account.
class UseAccount extends TikTokImportRoute {
  const UseAccount(this.accountId);
  final String accountId;
}

/// No account exists yet: make one, named after [handle] when known.
class CreateAccount extends TikTokImportRoute {
  const CreateAccount(this.handle);
  final String? handle;
}

/// Ambiguous: the user decides which account (or a new one).
class AskAccount extends TikTokImportRoute {
  const AskAccount();
}

/// Never guesses: a file with no handle, or an unknown one, is always asked
/// about as soon as an account exists (a renamed TikTok handle and the first
/// account migrated without a handle both land here).
TikTokImportRoute routeImport({
  required List<TikTokArchiveAccount> accounts,
  required String? handle,
}) {
  if (accounts.isEmpty) return CreateAccount(handle);
  final wanted = normalizeTikTokHandle(handle);
  if (wanted != null) {
    for (final account in accounts) {
      if (normalizeTikTokHandle(account.handle) == wanted) {
        return UseAccount(account.id);
      }
    }
  }
  return const AskAccount();
}
