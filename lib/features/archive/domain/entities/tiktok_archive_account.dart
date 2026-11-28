import 'package:flutter/foundation.dart';

/// `userName` as TikTok shows it: trimmed, no leading `@`, lower-case.
/// Empty input is "no handle" (null).
String? normalizeTikTokHandle(String? raw) {
  if (raw == null) return null;
  var value = raw.trim();
  if (value.startsWith('@')) value = value.substring(1).trim();
  value = value.toLowerCase();
  return value.isEmpty ? null : value;
}

@immutable
class TikTokArchiveAccount {
  const TikTokArchiveAccount({
    required this.id,
    required this.displayName,
    this.handle,
  });

  /// Generated once, never shown.
  final String id;
  final String displayName;

  /// TikTok handle when known; only used to match imports and syncs.
  final String? handle;

  TikTokArchiveAccount copyWith({
    String? displayName,
    String? handle,
    bool clearHandle = false,
  }) {
    return TikTokArchiveAccount(
      id: id,
      displayName: displayName ?? this.displayName,
      handle: clearHandle ? null : handle ?? this.handle,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'displayName': displayName,
    if (handle != null) 'handle': handle,
  };

  factory TikTokArchiveAccount.fromJson(Map<String, dynamic> json) {
    return TikTokArchiveAccount(
      id: json['id'] as String,
      displayName: json['displayName'] as String,
      handle: normalizeTikTokHandle(json['handle'] as String?),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is TikTokArchiveAccount &&
      other.id == id &&
      other.displayName == displayName &&
      other.handle == handle;

  @override
  int get hashCode => Object.hash(id, displayName, handle);
}

@immutable
class TikTokAccountRegistry {
  const TikTokAccountRegistry({required this.activeId, required this.accounts});

  final String activeId;
  final List<TikTokArchiveAccount> accounts;

  TikTokArchiveAccount get active => accounts.firstWhere(
    (account) => account.id == activeId,
    orElse: () => accounts.first,
  );

  TikTokAccountRegistry copyWith({
    String? activeId,
    List<TikTokArchiveAccount>? accounts,
  }) {
    return TikTokAccountRegistry(
      activeId: activeId ?? this.activeId,
      accounts: accounts ?? this.accounts,
    );
  }

  Map<String, dynamic> toJson() => {
    'activeId': activeId,
    'accounts': [for (final account in accounts) account.toJson()],
  };

  factory TikTokAccountRegistry.fromJson(Map<String, dynamic> json) {
    final accounts = [
      for (final raw in json['accounts'] as List<dynamic>)
        TikTokArchiveAccount.fromJson(Map<String, dynamic>.from(raw as Map)),
    ];
    if (accounts.isEmpty) {
      throw const FormatException('A registry needs at least one account');
    }
    final activeId = json['activeId'] as String?;
    return TikTokAccountRegistry(
      activeId: accounts.any((a) => a.id == activeId)
          ? activeId!
          : accounts.first.id,
      accounts: accounts,
    );
  }
}
