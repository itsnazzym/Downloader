import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tapload/core/ui/mobile/back_navigation.dart';
import 'package:tapload/features/docs/domain/doc_catalog.dart';
import 'package:tapload/core/ui/settings/widgets/settings_app_bar.dart';
import 'package:tapload/features/docs/domain/doc_model.dart';
import 'package:tapload/l10n/l10n_ext.dart';

import 'docs_home.dart';
import 'docs_reader.dart';

/// The settings page « Docs »: the hub of tutorials, or one tutorial's
/// step-by-step reader. [tutorialId] (the `?t=` of the route) opens a
/// tutorial directly; an unknown id, or one not offered on this platform,
/// shows the hub.
class DocsSettingsView extends ConsumerStatefulWidget {
  const DocsSettingsView({
    super.key,
    this.tutorialId,
    this.tutorials,
    this.platform,
  });

  final String? tutorialId;

  /// Defaults to [docTutorials]; tests inject their own.
  final List<DocTutorial>? tutorials;

  /// Defaults to [currentDocPlatform].
  final DocPlatform? platform;

  @override
  ConsumerState<DocsSettingsView> createState() => _DocsSettingsViewState();
}

class _DocsSettingsViewState extends ConsumerState<DocsSettingsView> {
  String? _openId;
  VoidCallback? _unregisterBack;

  @override
  void initState() {
    super.initState();
    _openId = widget.tutorialId;
    // Android Back leaves an open tutorial for the hub before leaving Docs.
    _unregisterBack = ref.read(backInterceptorsProvider).register(() {
      if (_openId == null || !mounted) return false;
      setState(() => _openId = null);
      return true;
    });
  }

  @override
  void dispose() {
    _unregisterBack?.call();
    super.dispose();
  }

  @override
  void didUpdateWidget(DocsSettingsView old) {
    super.didUpdateWidget(old);
    if (old.tutorialId != widget.tutorialId) _openId = widget.tutorialId;
  }

  @override
  Widget build(BuildContext context) {
    final platform = widget.platform ?? currentDocPlatform();
    final available = [
      for (final t in widget.tutorials ?? docTutorials)
        if (t.availableOn(platform)) t,
    ];
    DocTutorial? open;
    for (final t in available) {
      if (t.id == _openId) open = t;
    }
    if (open != null) {
      return DocsReader(
        key: ValueKey(open.id),
        tutorial: open,
        onClose: () => setState(() => _openId = null),
      );
    }
    // The bar is the settings pages' own: absent inside a design's frame, a
    // title with a back button on phones. The reader has its own header.
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: buildSettingsAppBar(context, title: context.l10n.settingsDocs),
      body: DocsHome(
        tutorials: available,
        onOpen: (t) => setState(() => _openId = t.id),
      ),
    );
  }
}
