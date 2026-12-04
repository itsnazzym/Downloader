# Contributing

Flutter app for **Android** and **Windows 10/11**, plus Manifest V3 browser extensions. Other platform folders are not a support goal.

## Setup

1. Fork [itsnazzym/Downloader](https://github.com/itsnazzym/Downloader) and clone your fork.
2. Install [Flutter stable](https://docs.flutter.dev/get-started/install/windows) (SDK `^3.10` per `pubspec.yaml`).
3. From the repo root:

```bash
flutter pub get
flutter analyze
flutter test
dart run tool/build_extension.dart
```

Optional: `flutter run -d windows` for the desktop UI.

After changing `extension/shared/`, always re-run `dart run tool/build_extension.dart` so `extension/chrome/` and `extension/firefox/` stay in sync.

## Pull requests

- Branch from `main` / `master` (`feature/…` or `fix/…`).
- Keep PRs focused. Do not commit secrets, `.env`, AMO JWT keys, or local binaries (`bin/gobird.exe`, signed `.xpi`).
- Use `.env.example` as the template for local Firefox signing; never copy real keys into git.
- Before opening a PR, run:

```bash
dart format --output=none --set-exit-if-changed lib/ test/ tool/
flutter analyze --no-fatal-infos
flutter test
node --test "test/extension/*.cjs"
```

CI (`.github/workflows/ci.yml`) runs `dart format lib/ test/ tool/`, `flutter analyze --no-fatal-infos`, `flutter test --coverage`, the extension tests (`node --test "test/extension/*.cjs"`), then a **30% line-coverage floor** (`dart run tool/check_coverage.dart --min 30 coverage/lcov.info`). A separate job rebuilds the extensions and runs `dart run tool/check_extension_contract.dart`. On `push` to `main`, `pull_request`, and `workflow_dispatch` it also builds Windows (Inno Setup `.exe` + portable zip) and an Android release `.apk` and uploads them as Actions artifacts. Version bump, git tag, and GitHub Release remain limited to `push` to `main` / `master`.

### Analyzer

`analysis_options.yaml` includes `package:flutter_lints/flutter.yaml`. CI keeps `--no-fatal-infos` because `flutter analyze` is **not** clean of infos/warnings yet (including `duplicate_ignore` on `LoggerService`). Do not drop `--no-fatal-infos` until a full `flutter analyze` (no extra flags) exits 0. Do not tighten lints in `analysis_options.yaml` in drive-by PRs.

## Dart style

Match the file you edit. The repo is formatted with `dart format`; quote style is mixed (`prefer_single_quotes` is not enabled). Conventions:

- Follow existing imports (`package:tapload/…` or relative) in that file.
- Prefer explicit types; avoid unused `dynamic` except JSON/`Map<String, dynamic>` boundaries.
- User-visible strings go in ARB (`lib/l10n/app_en.arb`, `app_fr.arb`, `app_ar.arb`) — do not hardcode UI copy.
- Do not add empty `catch` blocks; log with `LoggerService`.
- Feature code lives under `lib/features/<name>/{domain,data,presentation}/`. Shared UI, settings, and the local server live under `lib/core/`.

## Tests

```bash
flutter test
flutter test --coverage
dart run tool/check_coverage.dart --min 30 coverage/lcov.info
node --test "test/extension/*.cjs"
```

Widget tests that touch plugins should mock native channels (see existing `test/` helpers). Tests tagged `live` hit the network and are skipped by default (`flutter test --run-skipped -t live`). Coverage is line-based from `coverage/lcov.info`; the CI floor is 30%.

## Architecture

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
