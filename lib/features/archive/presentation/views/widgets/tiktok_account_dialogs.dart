import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_account.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';
import 'package:tapload/l10n/l10n_ext.dart';

String _problemText(BuildContext context, AccountEditResult result) {
  final l10n = context.l10n;
  return switch (result) {
    AccountEditResult.emptyName => l10n.archiveAccountNameEmpty,
    AccountEditResult.duplicateName => l10n.archiveAccountNameTaken,
    AccountEditResult.lastAccount => l10n.archiveAccountLastOne,
    AccountEditResult.unavailable => l10n.archiveAccountUnavailable,
    AccountEditResult.unknown || AccountEditResult.ok => '',
  };
}

/// Asks for a name; [submit] saves it and its refusal shows under the field.
Future<void> showAccountNameDialog(
  BuildContext context, {
  required String title,
  required Future<AccountEditResult> Function(String name) submit,
  String initial = '',
}) {
  return showDialog<void>(
    context: context,
    builder: (_) =>
        _NameDialog(title: title, initial: initial, submit: submit),
  );
}

Future<void> showRenameAccountDialog(
  BuildContext context,
  WidgetRef ref,
  TikTokArchiveAccount account,
) {
  final notifier = ref.read(tikTokArchiveProvider.notifier);
  return showAccountNameDialog(
    context,
    title: context.l10n.archiveAccountRename,
    initial: account.displayName,
    submit: (name) => notifier.renameAccount(account.id, name),
  );
}

Future<void> showNewAccountDialog(BuildContext context, WidgetRef ref) {
  final notifier = ref.read(tikTokArchiveProvider.notifier);
  return showAccountNameDialog(
    context,
    title: context.l10n.archiveAccountNew,
    submit: (name) => notifier.createAccount(name),
  );
}

Future<void> showDeleteAccountDialog(
  BuildContext context,
  WidgetRef ref,
  TikTokArchiveAccount account,
) async {
  final notifier = ref.read(tikTokArchiveProvider.notifier);
  final count = await notifier.videoCountOf(account.id);
  if (!context.mounted) return;
  final l10n = context.l10n;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.archiveAccountDelete),
      content: Text(l10n.archiveAccountDeleteConfirm(account.displayName, count)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(dialogContext).colorScheme.error,
          ),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.delete),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;
  final result = await notifier.deleteAccount(account.id);
  if (result != AccountEditResult.ok && context.mounted) {
    ScaffoldMessenger.maybeOf(
      context,
    )?.showSnackBar(SnackBar(content: Text(_problemText(context, result))));
  }
}

/// "Which account is this archive from?" for an import that could not be
/// matched. The account on screen is the suggested pick; Cancel imports nothing.
Future<void> showAccountPrompt(
  BuildContext context,
  WidgetRef ref,
  PendingImport pending,
) async {
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _AccountPrompt(pending: pending),
  );
  // No-op when a choice already resolved it.
  ref.read(tikTokArchiveProvider.notifier).cancelPendingImport();
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({
    required this.title,
    required this.initial,
    required this.submit,
  });
  final String title;
  final String initial;
  final Future<AccountEditResult> Function(String name) submit;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _controller = TextEditingController(text: widget.initial);
  String? _error;
  var _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() => _busy = true);
    final result = await widget.submit(_controller.text);
    if (!mounted) return;
    if (result == AccountEditResult.ok) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _busy = false;
      _error = _problemText(context, result);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(
          labelText: l10n.archiveAccountNameLabel,
          errorText: _error,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}

const _newAccountChoice = '\u0000new';

class _AccountPrompt extends ConsumerStatefulWidget {
  const _AccountPrompt({required this.pending});
  final PendingImport pending;

  @override
  ConsumerState<_AccountPrompt> createState() => _AccountPromptState();
}

class _AccountPromptState extends ConsumerState<_AccountPrompt> {
  late String _choice =
      ref.read(tikTokArchiveProvider).activeAccountId ?? _newAccountChoice;
  late final _name = TextEditingController(
    text: widget.pending.handle == null ? '' : '@${widget.pending.handle}',
  );
  String? _error;
  var _busy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    if (_busy) return;
    setState(() => _busy = true);
    final notifier = ref.read(tikTokArchiveProvider.notifier);
    final result = _choice == _newAccountChoice
        ? await notifier.resolvePendingImport(newAccountName: _name.text)
        : await notifier.resolvePendingImport(accountId: _choice);
    if (!mounted) return;
    if (result == AccountEditResult.ok) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _busy = false;
      _error = _problemText(context, result);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final accounts = ref.watch(tikTokArchiveProvider.select((s) => s.accounts));
    final handle = widget.pending.handle;
    return AlertDialog(
      title: Text(l10n.archiveAccountPromptTitle),
      content: SizedBox(
        width: 380,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                handle == null
                    ? l10n.archiveAccountPromptBodyNoHandle
                    : l10n.archiveAccountPromptBodyHandle(handle),
              ),
              RadioGroup<String>(
                groupValue: _choice,
                onChanged: (value) {
                  if (value != null) setState(() => _choice = value);
                },
                child: Column(
                  children: [
                    for (final account in accounts)
                      RadioListTile<String>(
                        value: account.id,
                        title: Text(account.displayName),
                        subtitle: account.handle == null
                            ? null
                            : Text('@${account.handle}'),
                      ),
                    RadioListTile<String>(
                      value: _newAccountChoice,
                      title: Text(l10n.archiveAccountNew),
                    ),
                  ],
                ),
              ),
              if (_choice == _newAccountChoice)
                TextField(
                  controller: _name,
                  autofocus: true,
                  decoration: InputDecoration(
                    labelText: l10n.archiveAccountNameLabel,
                    errorText: _error,
                  ),
                )
              else if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        TextButton(onPressed: _confirm, child: Text(l10n.confirm)),
      ],
    );
  }
}
