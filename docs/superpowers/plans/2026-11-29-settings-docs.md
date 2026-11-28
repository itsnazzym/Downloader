# Settings Docs Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a « Docs » section to the settings of every design: a hub of nine tutorials, each a step-by-step reader with animated, theme-coloured scenes annotated by rings, arrows and numbered badges, in fr / en / ar.

**Architecture:** One shared feature `lib/features/docs/`: tutorials are code data (`DocTutorial` → `DocStep` → scene widget + annotations). A `SceneStage` scales a fixed-size scene with `FittedBox` and overlays a `DocAnnotationLayer` that finds named `SceneAnchor` rects in the stage's own coordinate space, so rings and arrows follow the scene at any width and in RTL. One route `/settings/docs` (`?t=<id>`) is rendered by `DesignedPage`, so each of the 8 designs frames it with its own shell; each shell's section list gains the entry.

**Tech Stack:** Flutter 3.x, flutter_riverpod, go_router, gen-l10n (`lib/l10n/*.arb`), `CustomPainter`. No new package, no new asset.

**Spec:** `docs/superpowers/specs/2026-11-29-settings-docs-design.md`

## Global Constraints

- Branch `feat/settings-docs`; never push, never commit `CLAUDE.md` or Master Console files (`_mc/`, `scripts/`, `_docs/`…). Commit messages in English, ending with `Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>`.
- No dependency added (`flutter_svg` is absent), no asset added.
- Flutter is not on PATH: use `C:\Users\entre\dev-tools\flutter\bin\flutter.bat` (written `flutter` below). Close the running app before compiling.
- Every tutorial has 3 to 5 steps. Copy: short sentences, tutoiement, no jargon; title ≤ 6 words, body ≤ 2 sentences. fr / en / ar all required; Arabic is ours and flagged for native review.
- Colours come from `AppColors.of(context)`; the annotation colour from `docMarkerColor` (≥ 3:1 against the preset's `surface` and `background`).
- Scenes: fixed sizes `DocSceneSize.window` 480×300, `.phone` 260×460, `.popup` 360×540, scaled uniformly by `FittedBox`.
- Animations finite (no repeating controller: tests never hang) and skipped when `MediaQuery.disableAnimationsOf(context)`.
- Tilt (pointer perspective) is the only 3D effect.
- Route `/settings/docs`; unknown `?t=` or a tutorial not available on the platform shows the hub.
- Terminal design: shortcut key `d`.
- Tutorials: 9 (extension ×3, tiktok ×3, devices ×1, advanced ×2), ids in Task 6-10.
- Done = all 9 tutorials, full `flutter test` and `flutter analyze` green with numbers reported.

## Review Focus

1. 320 px wide / text scale 1.5: reader and hub do not overflow (Task 4 test).
2. Arabic RTL: badge/ring land on the same elements as in LTR, the 4-digit code stays left-to-right (Task 2 and Task 6 tests).
3. Reduced animations: annotations appear at once and `pumpAndSettle` terminates (Task 2 test).
4. `?t=unknown`, and a Windows-only tutorial on Android: hub shown, no exception (Task 4 test).
5. An annotation naming a missing anchor: asserts in debug (catches typos in tests), draws nothing in release (Task 2 test).

---

## File Structure

```
lib/features/docs/
  domain/doc_model.dart            types: DocCategory, DocPlatform, DocSceneSize, DocAnnotation*, DocStep, DocTutorial
  domain/doc_catalog.dart          docTutorials, docTutorialsFor(), docTutorialById()
  presentation/doc_marker.dart     docMarkerColor(), contrastRatio()
  presentation/scene/scene_stage.dart     SceneStage, SceneAnchor, PerspectiveTilt
  presentation/scene/doc_annotation_layer.dart  DocAnnotationLayer + painters
  presentation/scene/scene_kit.dart       SceneWindow, ScenePhone, ScenePopup, SceneRow, SceneButton, SceneToggle, SceneCard, SceneCode, SceneQr
  presentation/docs_settings_view.dart    DocsSettingsView (hub or reader)
  presentation/docs_home.dart             DocsHome
  presentation/docs_reader.dart           DocsReader
  presentation/tutorials/<id>.dart        one file per tutorial: the DocTutorial const-like value
test/features/docs/                 one test file per task + docs_test_harness.dart
```

---

### Task 1: Model, catalog registry, marker colour

**Files:** Create `domain/doc_model.dart`, `domain/doc_catalog.dart`, `presentation/doc_marker.dart`; Test `test/features/docs/doc_model_test.dart`.

**Interfaces — Produces:**
```dart
typedef DocText = String Function(AppLocalizations l10n);
enum DocCategory { extension, tiktok, devices, advanced }
enum DocPlatform { windows, android }
enum DocSceneSize { window, phone, popup }          // .size => Size(480,300)/(260,460)/(360,540)
enum DocArrowFrom { top, bottom, start, end }       // start/end follow Directionality
sealed class DocAnnotation { const DocAnnotation(this.anchor); final String anchor; }
class DocRing extends DocAnnotation { const DocRing(super.anchor, {this.padding = 6}); final double padding; }
class DocArrow extends DocAnnotation { const DocArrow(super.anchor, {this.from = DocArrowFrom.bottom}); final DocArrowFrom from; }
class DocBadge extends DocAnnotation { const DocBadge(super.anchor, this.number); final int number; }
class DocStep { const DocStep({required this.title, required this.body, required this.size, required this.scene, this.annotations = const []}); final DocText title, body; final DocSceneSize size; final WidgetBuilder scene; final List<DocAnnotation> annotations; }
class DocTutorial { const DocTutorial({required this.id, required this.category, required this.icon, required this.platforms, required this.title, required this.summary, required this.steps}); ... bool availableOn(DocPlatform p); }
final List<DocTutorial> docTutorials;                       // empty until Task 6
List<DocTutorial> docTutorialsFor(DocPlatform p);           // filtered, catalog order
DocTutorial? docTutorialById(String? id);
DocPlatform currentDocPlatform();                           // PlatformInfo.isMobile ? android : windows
Color docMarkerColor(ThemePreset preset);
double contrastRatio(Color a, Color b);                     // WCAG
```

- [ ] **Step 1: Write the failing tests** in `doc_model_test.dart`: `contrastRatio(white, black) ≈ 21`; `docMarkerColor` over every `ThemePresets.all` has `contrastRatio ≥ 3` against both `preset.surface` and `preset.background`; `docTutorialById(null)` and `docTutorialById('nope')` are null; `DocSceneSize.popup.size == Size(360, 540)`.
- [ ] **Step 2:** Run `flutter test test/features/docs/doc_model_test.dart` — FAIL (files missing).
- [ ] **Step 3: Implement** the types above. `docMarkerColor`: start from `preset.accent`, `Color.lerp` toward white (dark surfaces) or black (light surfaces) in 5 % steps until both contrasts reach 3:1.
- [ ] **Step 4:** Re-run — PASS.
- [ ] **Step 5: Commit** `feat(docs): tutorial model and annotation colour`.

### Task 2: Stage, anchors and annotation layer

**Files:** Create `scene/scene_stage.dart`, `scene/doc_annotation_layer.dart`; Test `test/features/docs/scene_stage_test.dart`.

**Interfaces — Consumes:** Task 1 types. **Produces:**
```dart
class SceneAnchor extends StatefulWidget { const SceneAnchor({super.key, required this.name, required this.child}); }
class SceneStage extends StatelessWidget {
  const SceneStage({super.key, required this.size, required this.scene, required this.annotations});
  final DocSceneSize size; final Widget scene; final List<DocAnnotation> annotations;
}
class PerspectiveTilt extends StatelessWidget { const PerspectiveTilt({super.key, required this.child}); }
```

Behaviour the tests pin: the stage is `FittedBox(contain) > SizedBox(size) > Stack[scene, DocAnnotationLayer]`; each `SceneAnchor` reports its rect to the layer **in the SizedBox's coordinate space** (`localToGlobal(Offset.zero, ancestor: stageBox) & size`, measured post-frame), so scaling never moves annotations. The layer paints in order (ring stroke drawn with `PathMetric.extractPath`, 450 ms; arrow after; badge pops) via one `AnimationController` of 900 ms, restarted when `annotations` or `size` change (step change); with `disableAnimations` it jumps to 1. `DocBadge` sits at the anchor's top-end corner (directional). `DocArrow` points at the anchor edge from the chosen side. Missing anchor: `assert(false, 'unknown anchor …')` in debug, skipped in release.

- [ ] **Step 1: Write failing tests**: (a) a ring on anchor `a` has its painted rect equal to the anchor rect ± padding when the stage is rendered at 480×300 and again inside a 240×150 parent (rect scales with the stage: assert via a `@visibleForTesting` `DocAnnotationLayerState.resolvedRects`); (b) in `Directionality(rtl)` a `DocBadge` on a row whose anchor is the first child resolves on the right half of the stage, in LTR on the left half; (c) with `MediaQuery(disableAnimations: true)` `tester.pumpAndSettle()` returns and progress is 1 after one frame; (d) an unknown anchor throws an `AssertionError` in debug.
- [ ] **Step 2:** Run — FAIL.
- [ ] **Step 3: Implement** both files. Use `docMarkerColor(AppColors.of(context).preset)` as annotation colour, 2.5 px strokes, round caps. `PerspectiveTilt`: `MouseRegion` + `TweenAnimationBuilder` rotating at most 4° on X/Y with `Matrix4.identity()..setEntry(3, 2, 0.001)`; returns `child` when animations are disabled.
- [ ] **Step 4:** Run — PASS. **Step 5: Commit** `feat(docs): scene stage, anchors and animated annotations`.

### Task 3: Scene kit

**Files:** Create `scene/scene_kit.dart`; Test `test/features/docs/scene_kit_test.dart`.

**Interfaces — Produces** (all pure widgets, coloured from `AppColors`, texts passed in by the caller so they are localized; no text hard-coded):
```dart
class SceneWindow extends StatelessWidget { const SceneWindow({super.key, required this.child, this.railItems = 4, this.activeRail = 0}); }
class ScenePhone extends StatelessWidget { const ScenePhone({super.key, required this.child}); }
class ScenePopup extends StatelessWidget { const ScenePopup({super.key, required this.child}); }   // extension popup frame
class SceneRow extends StatelessWidget { const SceneRow({super.key, required this.title, this.subtitle, this.leading, this.trailing}); }
class SceneButton extends StatelessWidget { const SceneButton(this.label, {super.key, this.primary = true}); }
class SceneToggle extends StatelessWidget { const SceneToggle({super.key, this.on = true}); }
class SceneCard extends StatelessWidget { const SceneCard({super.key, required this.child}); }
class SceneCode extends StatelessWidget { const SceneCode(this.digits, {super.key}); }   // forces TextDirection.ltr
class SceneQr extends StatelessWidget { const SceneQr({super.key}); }                  // static decorative modules, no qr_flutter
```

- [ ] **Step 1: Write failing test**: pump every widget in `SceneStage(size: window)` for `ThemePresets.all` × `Locale('fr'|'ar')`; expect no exception (no overflow); `SceneCode('0042')` renders `0042` left-to-right inside an RTL parent (`tester.getTopLeft` of the first digit < the last).
- [ ] **Step 2:** FAIL. **Step 3:** Implement; keep each piece ≤ 40 lines; the rail icons are neutral rounded rects (no real icons needed). **Step 4:** PASS. **Step 5: Commit** `feat(docs): scene kit`.

### Task 4: Home, reader and view

**Files:** Create `docs_settings_view.dart`, `docs_home.dart`, `docs_reader.dart`; Test `test/features/docs/docs_reader_test.dart`, `test/features/docs/docs_test_harness.dart`.

**Interfaces — Produces:**
```dart
class DocsSettingsView extends StatelessWidget { const DocsSettingsView({super.key, this.tutorialId, this.tutorials, this.platform}); }
// tutorials/platform default to docTutorials / currentDocPlatform(); tests inject their own.
class DocsHome extends StatelessWidget { const DocsHome({super.key, required this.tutorials, required this.onOpen}); }
class DocsReader extends StatefulWidget { const DocsReader({super.key, required this.tutorial, required this.onClose}); }
// harness: Future<void> pumpDocs(WidgetTester, {Widget? view, ThemePreset preset, Locale locale, Size size, double textScale}) 
```
Hub: categories in `DocCategory` order, title via `SectionTitle`, one card per tutorial (icon, title, summary, « N étapes » via a pluralised ARB key `docsStepCount`, tap → `context.go('/settings/docs?t=<id>')`; `DocsSettingsView` reads `tutorialId` and picks reader vs hub). Reader: scrollable column (header with back button + `n / total`, `PerspectiveTilt(SceneStage)`, step title and body, dots, pinned bottom bar Previous / Next, last step « Terminer » → `onClose`). `←` `→` keys step, `Esc` closes; dots tappable; step change cross-fades the stage (`AnimatedSwitcher`, 250 ms, keyed by step index). Card surfaces use `DesignSkin.of(context)?.panel` when present. New ARB keys (fr/en/ar, then `flutter gen-l10n`): `settingsDocs`, `docsStepCount`, `docsPrevious`, `docsNext`, `docsDone`, `docsCategoryExtension`, `docsCategoryTiktok`, `docsCategoryDevices`, `docsCategoryAdvanced`, `docsHomeTitle`.

- [ ] **Step 1: Write failing tests** with a two-tutorial fake catalog (3 steps / 4 steps, one `DocPlatform.windows` only): hub lists both on Windows and only the shared one on Android; tapping a card opens the reader (step 1/3), Next/→ advance, Previous/← go back, dots jump, last step shows « Terminer » and returns to hub; `tutorialId: 'unknown'` and the Windows-only id on Android show the hub; at `Size(320, 640)` with `textScale 1.5` and `Locale('ar')` hub and reader pump without exception.
- [ ] **Step 2:** FAIL. **Step 3:** Implement; `flutter gen-l10n` after editing the three `.arb`. **Step 4:** PASS. **Step 5: Commit** `feat(docs): hub and step reader`.

### Task 5: Route and the entry in every design

**Files:** Modify `lib/core/router/app_router.dart`; `lib/core/ui/sidebar/sidebar.dart` (after Smart Organizer, `Icons.menu_book_outlined`); `lib/core/ui/settings/settings_hub_view.dart` (generic `_HubEntry` list, outside the `isMobile` branch, and `_OledSettingsHub` `_HubRow`); `lib/core/ui/shell/shell_strips.dart`; `lib/core/ui/shell/chromes/terminal_chrome.dart` (`_settingsSection` case); the section lists of `nocturne_settings.dart`, `oled_settings.dart` (plus ARB `oledLeadDocs`), `ios_settings.dart` (tint `IosTints.gray`), `pastille_settings.dart`, `porcelaine_settings.dart`, `signal_settings.dart`, `studio_settings.dart`, `terminal_settings.dart` (`('d', '/settings/docs', l10n.settingsDocs)`; confirm `d` is not bound in `TerminalPageKeys`); Test `test/features/docs/docs_entries_test.dart`.

- [ ] **Step 1: Find every list**: `grep -rn "settings/smart_organizer\|smartOrganization" lib` ; the files above are the known ones, add any other hit. Check `mobileBackTarget` (`lib/core/ui/mobile/`) maps `/settings/docs` to `/settings`.
- [ ] **Step 2: Write the failing test** `docs_entries_test.dart`, modelled on `test/features/designs/archive_accounts_surfaces_test.dart` (same overrides, real router): for each `ThemePresets.all` preset open `/settings/docs` and expect the hub heading `Docs` and the nav entry (text matching `/docs/i` at least twice; terminal lower-cases), no exception; for the plain sidebar preset too. One extra case: Android (`PlatformInfo.debugForceMobile = true`) `/settings` shows a « Docs » row.
- [ ] **Step 3:** Run — FAIL.
- [ ] **Step 4:** Add the route `GoRoute(path: '/settings/docs', builder: (c, s) => DesignedPage(route: DesignRoute.settings, fallback: DocsSettingsView(tutorialId: s.uri.queryParameters['t'])))` and the entries (order: just before « Avancé » is not required; **last** in every list, identical everywhere).
- [ ] **Step 5:** Run the new test, then the existing `test/features/designs/` and `test/core/ui/` suites: fix any assertion that counts sections or rows. PASS.
- [ ] **Step 6: Commit** `feat(docs): /settings/docs route and entry in every design`.

### Task 6: Tutorial « Appairer avec le code » (reference slice) and catalog integrity test

**Files:** Create `tutorials/pair_extension.dart`; Modify `domain/doc_catalog.dart` (register), the three `.arb`; Test `test/features/docs/doc_catalog_test.dart`, `test/features/docs/pair_extension_test.dart`.

Tutorial `pair-extension`, category `extension`, `Icons.link_rounded`, `{windows}`, 4 steps. Facts to confirm first in `docs/superpowers/specs/2026-11-27-extension-pairing-design.md`, `lib/core/ui/pairing/pairing_invite_dialog.dart` and `lib/core/ui/settings/widgets/paired_browsers_panel.dart` (strings and buttons are those of the app, reuse their ARB wording):
1. Popup: badge « ? », « En attente de validation dans l'application », 4-digit code (`ScenePopup` + `SceneCode('0042')`; anchor `code`; ring + badge 1).
2. App: invitation dialog showing the same code (`SceneWindow` + `SceneCard` + `SceneCode`; anchors `code`, ring + badge 2).
3. Press Autoriser (anchor `allow`; ring + arrow); note Refuser = 10 min pause, Toujours refuser = 24 h, invitation expires after 2 min (body text).
4. Réglages › Extension: the browser listed in « Navigateurs appairés » with a revoke action (anchors `browser`, `revoke`).

- [ ] **Step 1: Write failing tests.** `doc_catalog_test.dart` (generic, covers all tutorials from now on): for each tutorial and each of `fr`, `en`, `ar` (`lookupAppLocalizations`), `title`, `summary` and every step `title`/`body` are non-empty, and the `ar` strings differ from `en`; every tutorial has 3–5 steps; ids are unique; every step pumped in `SceneStage` (via the Task 4 harness, presets `signal` and `porcelaine`, locales fr and ar) throws nothing (unknown anchors assert). `pair_extension_test.dart`: step 1's scene shows `0042`; in `ar` the digits remain `0042` left-to-right.
- [ ] **Step 2:** Run — FAIL. **Step 3:** Write the strings (fr / en / ar) and the scenes; register the tutorial first in `docTutorials`; `flutter gen-l10n`. **Step 4:** PASS.
- [ ] **Step 5: Checkpoint visual**: a test `test/features/designs/docs_surfaces_test.dart` (modelled on `archive_accounts_surfaces_test.dart`, writes `build/visual/docs_*.png`, fails only on a crash) renders the hub and each step of this tutorial in `porcelaine` and `terminal`, fr and ar. Look at the PNGs; fix what is wrong; send 4 of them to the parent session as proof of the reference slice.
- [ ] **Step 6: Commit** `feat(docs): pair-the-extension tutorial`.

### Task 7: Tutorials « Installer l'extension » and « Utiliser le panneau »

**Files:** Create `tutorials/install_extension.dart`, `tutorials/extension_panel.dart`; register; `.arb`; Test `test/features/docs/extension_tutorials_test.dart`.

Facts to confirm first: `lib/core/ui/settings/plugins_settings_view.dart` (where the install buttons are), `lib/core/ui/settings/widgets/extension_install_guide_dialog.dart` and ARB keys `extensionStep*` (Chrome/Edge/Brave: download, copy path, open install page, then in the browser developer mode › Load unpacked › Ctrl+V; Firefox: confirm the XPI), `extension/README.md` § Panel.
- `install-extension` (`Icons.extension_rounded`, windows, 4 steps): open Réglages › Plugins and pick the browser; wait for the guide dialog; confirm in the browser (developer mode + Load unpacked + Ctrl+V, or Firefox XPI); pin the icon.
- `extension-panel` (`Icons.view_sidebar_outlined`, windows, 4 steps): open the panel from the popup on x.com / tiktok.com; select (click, Shift+click, drag); send, then follow the live queue (progress, speed, cancel); Like / Favori on X cards with the one-time warning and its limit.

- [ ] **Step 1: Write failing test**: both tutorials registered, 3–5 steps, step scenes pump in `ar` and `fr` (the generic catalog test from Task 6 already iterates them — add a case asserting the two ids exist). **Step 2:** FAIL. **Step 3:** Implement (popup scenes use `ScenePopup`, panel uses `SceneCard` grid with `SceneToggle`/`SceneButton`); `flutter gen-l10n`. **Step 4:** PASS. **Step 5: Commit** `feat(docs): extension install and panel tutorials`.

### Task 8: TikTok tutorials (import, accounts, sync)

**Files:** Create `tutorials/tiktok_import.dart`, `tutorials/tiktok_accounts.dart`, `tutorials/tiktok_sync.dart`; register; `.arb`; Test `test/features/docs/tiktok_tutorials_test.dart`.

Facts to confirm first: `lib/features/archive/presentation/views/widgets/tiktok_account_bar.dart`, `tiktok_account_dialogs.dart`, `providers/tiktok_import_routing.dart`, `tiktok_archive_provider.dart` (`TikTokAccountMismatch`), `lib/core/services/local_server_service.dart` ~l.1140 (mismatch message), ARB `archiveDesk*`, `archiveAccount*`. All three: `{windows, android}`; reuse the app's own wording.
- `tiktok-import` (3 steps): export the data from TikTok (JSON); import it from Archives (`archiveDeskImportTitle`); choose the account in « De quel compte vient cette archive ? » (shown when the file's @handle matches no account or has none).
- `tiktok-accounts` (4 steps): the account bar above Archives (name; tap renames with one account); from two accounts the name is a selector (switch); the menu: rename, delete (confirm, definitive), new account; « Oublier @handle ».
- `tiktok-sync` (4 steps): keep TikTok open in a browser with the extension; press « Synchroniser mes collections »; the sync is bound to the selected account; refused when the browser is signed in to another TikTok account (switch account or sign in to the right one). Android: scene uses `ScenePhone`.

- [ ] **Step 1: Failing test**: three ids registered, `availableOn(android)` true for all three, scenes pump on a phone-size view in `fr`/`ar`. **Step 2:** FAIL. **Step 3:** Implement. **Step 4:** PASS. **Step 5: Commit** `feat(docs): TikTok import, accounts and sync tutorials`.

### Task 9: Tutorial « Envoyer vers le téléphone »

**Files:** Create `tutorials/device_transfer.dart`; register; `.arb`; Test in `test/features/docs/transfer_tutorial_test.dart`.

Facts to confirm: `lib/features/transfer/presentation/` and ARB `transfer*` (`transferSubtitle`, `transferDirectIpTitle`, `transferOnlyNewToggle`, `transferWaitingPeer`, `transferIncomingTitle`). `device-transfer`, `Icons.send_to_mobile_rounded`, `{windows, android}`, 4 steps: same Wi-Fi, scan the QR (`SceneQr`) or connect by IP; choose what to send (a creator or the whole library); send, then accept on the phone (`ScenePhone` with Accept/Reject); « uniquement les nouveautés ».

- [ ] **Step 1: Failing test** (registered, 3–5 steps, phone scene pumps). **Step 2:** FAIL. **Step 3:** Implement. **Step 4:** PASS. **Step 5: Commit** `feat(docs): device transfer tutorial`.

### Task 10: Tutorials « Passer par Tor » and « Organisation intelligente »

**Files:** Create `tutorials/tor_proxy.dart`, `tutorials/smart_organizer.dart`; register; `.arb`; Test `test/features/docs/advanced_tutorials_test.dart`.

Facts to read first (the spec leaves them open): `lib/core/ui/settings/advanced_settings_view.dart` (Tor toggle and status strings `torProxy*`), `lib/core/services/tor/tor_proxy_service.dart`, README « Tor » line (downloads fail rather than bypass the proxy), `lib/core/ui/settings/smart_organizer_settings_view.dart` and `lib/core/plugins/builtin/smart_organizer_plugin.dart` (rules key, smart guess). Both `{windows}`, `Icons.shield_outlined` / `Icons.auto_awesome_motion_outlined`, 3–4 steps each, only behaviours confirmed in those files.

- [ ] **Step 1: Failing test** (registered, 3–5 steps, scenes pump). **Step 2:** FAIL. **Step 3:** Implement. **Step 4:** PASS. **Step 5: Commit** `feat(docs): Tor and smart organizer tutorials`.

### Task 11: Verification and changelog

**Files:** Modify `CHANGELOG.md` (under `[Unreleased]` › Added: « Docs section in the settings: nine step-by-step tutorials with annotated, theme-aware illustrations (fr / en / ar) »); extend `test/features/designs/docs_surfaces_test.dart`.

- [ ] **Step 1:** Extend the surface test to render the hub and one step of every tutorial in all 8 presets in `fr`, and the pairing tutorial in `ar`; review the PNGs for overflow, wrong annotation positions and contrast; fix.
- [ ] **Step 2:** Windows: build and run the app (`flutter run -d windows`, app closed first), open Réglages › Docs in at least three designs, step through a tutorial with the keyboard and the mouse; capture screenshots. Android: check `adb devices` / emulators; if one exists run on it and capture the hub and a tutorial; if none is available, say so in the report.
- [ ] **Step 3:** Run `flutter test` (whole suite) and `flutter analyze`; report the exact passed/failed counts and analyzer output.
- [ ] **Step 4:** `flutter gen-l10n` leaves no diff; `git status` shows only intended files (no `CLAUDE.md`, no Master Console files).
- [ ] **Step 5: Commit** `docs: changelog entry for the Docs section`. Send the screenshots to the parent session; do not push.
