import 'package:tapload/core/platform/platform_info.dart';

import '../presentation/tutorials/device_transfer.dart';
import '../presentation/tutorials/extension_panel.dart';
import '../presentation/tutorials/install_extension.dart';
import '../presentation/tutorials/pair_extension.dart';
import '../presentation/tutorials/smart_organizer.dart';
import '../presentation/tutorials/tiktok_accounts.dart';
import '../presentation/tutorials/tiktok_import.dart';
import '../presentation/tutorials/tiktok_sync.dart';
import '../presentation/tutorials/tor_proxy.dart';
import 'doc_model.dart';

/// Every tutorial, in the order the hub lists them within a category.
final List<DocTutorial> docTutorials = <DocTutorial>[
  installExtensionTutorial,
  pairExtensionTutorial,
  extensionPanelTutorial,
  tiktokImportTutorial,
  tiktokAccountsTutorial,
  tiktokSyncTutorial,
  deviceTransferTutorial,
  torProxyTutorial,
  smartOrganizerTutorial,
];

List<DocTutorial> docTutorialsFor(DocPlatform platform) => [
  for (final t in docTutorials)
    if (t.availableOn(platform)) t,
];

DocTutorial? docTutorialById(String? id) {
  if (id == null) return null;
  for (final t in docTutorials) {
    if (t.id == id) return t;
  }
  return null;
}

DocPlatform currentDocPlatform() =>
    PlatformInfo.isMobile ? DocPlatform.android : DocPlatform.windows;
