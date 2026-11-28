import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_account.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/features/archive/presentation/views/widgets/tiktok_account_dialogs.dart';
import 'package:tapload/l10n/l10n_ext.dart';

/// Puts the account bar above an archive screen, whatever design draws it.
class TikTokAccountScope extends StatelessWidget {
  const TikTokAccountScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TikTokAccountBar(),
        Expanded(child: child),
      ],
    );
  }
}

enum _Action { rename, delete, create, forgetHandle }

/// The account the archive on screen belongs to. One account: its name, tap to
/// rename. Two or more: the name is a selector (switch, rename, delete, new).
class TikTokAccountBar extends ConsumerWidget {
  const TikTokAccountBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(tikTokArchiveProvider.select((s) => s.accounts));
    final activeId = ref.watch(
      tikTokArchiveProvider.select((s) => s.activeAccountId),
    );
    if (accounts.isEmpty) return const SizedBox.shrink();
    final active = accounts.firstWhere(
      (a) => a.id == activeId,
      orElse: () => accounts.first,
    );
    final scheme = Theme.of(context).colorScheme;
    final label = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.account_circle_outlined, size: 18, color: scheme.primary),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            active.displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: scheme.onSurface),
          ),
        ),
        if (accounts.length > 1) ...[
          const SizedBox(width: 4),
          Icon(
            Icons.expand_more_rounded,
            size: 18,
            color: scheme.onSurfaceVariant,
          ),
        ],
      ],
    );

    final Widget control = accounts.length == 1
        ? InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () => showRenameAccountDialog(context, ref, active),
            child: _Pill(child: label),
          )
        : PopupMenuButton<Object>(
            tooltip: context.l10n.archiveAccountSwitch,
            position: PopupMenuPosition.under,
            onSelected: (value) => _onSelected(context, ref, active, value),
            itemBuilder: (menuContext) => [
              for (final account in accounts)
                CheckedPopupMenuItem<Object>(
                  value: account.id,
                  checked: account.id == active.id,
                  child: Text(account.displayName),
                ),
              const PopupMenuDivider(),
              PopupMenuItem<Object>(
                value: _Action.rename,
                child: Text(context.l10n.archiveAccountRename),
              ),
              if (active.handle != null)
                PopupMenuItem<Object>(
                  value: _Action.forgetHandle,
                  child: Text(
                    context.l10n.archiveAccountForgetHandle(active.handle!),
                  ),
                ),
              PopupMenuItem<Object>(
                value: _Action.delete,
                child: Text(context.l10n.archiveAccountDelete),
              ),
              PopupMenuItem<Object>(
                value: _Action.create,
                child: Text(context.l10n.archiveAccountNew),
              ),
            ],
            child: _Pill(child: label),
          );

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 0),
        child: control,
      ),
    );
  }

  void _onSelected(
    BuildContext context,
    WidgetRef ref,
    TikTokArchiveAccount active,
    Object value,
  ) {
    switch (value) {
      case _Action.rename:
        showRenameAccountDialog(context, ref, active);
      case _Action.delete:
        showDeleteAccountDialog(context, ref, active);
      case _Action.create:
        showNewAccountDialog(context, ref);
      case _Action.forgetHandle:
        ref.read(tikTokArchiveProvider.notifier).forgetHandle(active.id);
      case final String id:
        ref.read(tikTokArchiveProvider.notifier).switchAccount(id);
    }
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(maxWidth: 320),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: child,
    );
  }
}
