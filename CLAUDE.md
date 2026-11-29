# TapLoad (Flutter : Android + Windows, extensions navigateur MV3)

## Commandes

- `flutter` n'est pas dans le PATH, ni dans bash ni dans PowerShell : appelle `<flutter.sdk>\bin\flutter.bat`, avec `flutter.sdk` lu dans `android/local.properties`.
- Vérifications, les mêmes que la CI (`.github/workflows/ci.yml`) :
  - `dart format lib/ test/ tool/`
  - `flutter analyze --no-fatal-infos` (garde ce flag : l'analyse remonte encore des infos)
  - `flutter test` ; un seul fichier : `flutter test test/<chemin>_test.dart`
  - `node --test "test/extension/*.cjs"`
  - couverture : `flutter test --coverage`, puis `dart run tool/check_coverage.dart --min 30 coverage/lcov.info`
- Les tests tagués `live` sont ignorés par défaut : `flutter test --run-skipped -t live`.
- APK release arm64 : `flutter build apk --release --target-platform android-arm64`. Le skill `/apk` enchaîne tests, build et envoi.

## Règles du dépôt

- Extensions : modifie `extension/shared/`, jamais `extension/chrome/` ni `extension/firefox/`, qui sont des copies générées. Régénère-les avec `dart run tool/build_extension.dart`, puis vérifie avec `dart run tool/check_extension_contract.dart`.
- Textes visibles par l'utilisateur : dans les ARB (`lib/l10n/app_en.arb`, `app_fr.arb`, `app_ar.arb`), jamais en dur.
- Version : à chaque push sur `main`, la CI incrémente `pubspec.yaml` et la version des extensions, crée le tag et publie la release (commit `chore(release): vX.Y.Z`). Ne change pas la version à la main et ne commence jamais un message de commit par `chore(release):`, la CI ignore ces commits.
- Flutter : la CI épingle 3.44.8 (Gradle 8.13, AGP 8.11), le SDK local peut être plus récent. Si un build Android échoue, compare `flutter --version` avec la CI avant de toucher à Gradle.

## Livraison

- Avant d'annoncer un changement d'UI comme terminé, vérifie-le sur l'émulateur Android et envoie les captures d'écran dans la conversation.
- Après un build d'APK, envoie-le sur gofile et donne le lien de téléchargement.

## Repères

- Architecture : `docs/ARCHITECTURE.md`. Style Dart et conventions de PR : `CONTRIBUTING.md`.
