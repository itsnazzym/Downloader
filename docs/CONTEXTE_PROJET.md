# TapLoad : contexte du projet

> État au 4 décembre 2026. Ce fichier se suffit à lui-même : il donne à un agent qui ne connaît pas le dépôt de quoi travailler dessus sans se tromper. En cas de désaccord avec un autre document, le code et `.github/workflows/ci.yml` font foi.

## 1. Produit

TapLoad est un téléchargeur multimédia open source (MIT), sans publicité, pour **Android** et **Windows 10/11**. Il enregistre des vidéos et des pistes audio depuis une page de navigateur (extension) ou depuis le menu Partager d'Android. L'interface existe en français, en anglais et en arabe (RTL).

- Dépôt : `https://github.com/itsnazzym/Downloader`, branche principale `main`.
- Paquet Dart : `tapload`. Paquet Android : `com.downloader.tapload`.
- Version : gérée par la CI (v1.0.34 sur `main` au 2026-12-04). Extension navigateur : 2.2.6.
- Distribution : GitHub Releases (installeur `.exe` Inno Setup, `.zip` portable, `.apk` arm64, `.xpi` Firefox signé, dossier Chrome à charger en mode développeur).

### Fonctionnalités

| Fonction | Détail |
|---|---|
| Téléchargement | Choix de la qualité ou audio seul, file d'attente, accélération `aria2c`, remuxage `ffmpeg`. Moteurs : `yt-dlp`, `gallery-dl`, sources maison pour Kick et les posts photo TikTok. |
| Extension navigateur | Chrome, Brave, Edge, Firefox (Manifest V3). Envoie l'onglet courant à l'app, affiche la file en direct, panneau de flux X et TikTok. |
| Android | Partage depuis une autre app, navigateur intégré avec capture des flux, fichiers dans `Download/TapLoad/`. |
| Archive TikTok | Import de l'export JSON de TikTok, plusieurs comptes, collections synchronisées depuis le navigateur, lecteur vertical. |
| Envoi local | Transfert PC ↔ téléphone sur le réseau local, par QR code ou adresse IP (protocole de type LocalSend). |
| Tor (Windows, optionnel) | Démarre avec le réglage proxy. Si le proxy est indisponible, le téléchargement échoue : jamais de contournement. |
| Statistiques | Usage du stockage, tailles de dossiers, graphiques. |
| Plugins | Modules activables dans les réglages (voir section 5). |
| Designs | Huit habillages complets de l'interface (voir section 6). |
| Docs intégrées | Neuf tutoriels animés dans les réglages. |
| X Feed (expérimental) | Via le binaire `gobird`. Désactivé par défaut, voir `third_party/gobird/RISK_NOTICE.md`. |

### Décisions produit à respecter

- **Pas d'IA dans l'app.** Les fonctions et les textes « IA » ont été retirés (commit `5ee3298`). Ne pas en réintroduire.
- **Les réglages doivent être réels.** Un audit a supprimé ou rendu fonctionnelles les options qui ne faisaient rien (cookies « Auto », démarrage automatique, Ne pas déranger). Toute nouvelle option doit avoir un effet vérifiable.
- **Confidentialité.** Le serveur local n'écoute que sur `127.0.0.1`.

## 2. Stack

- **Flutter / Dart** (SDK Dart `^3.10.7`). La CI épingle **Flutter 3.44.8** (Gradle 8.13, AGP 8.11). Flutter 3.50 et suivants exigent Gradle 9 et ne compilent pas encore le projet.
- **État** : Riverpod (`flutter_riverpod` 2.x). **Routage** : `go_router` 17.
- **Bureau** : `window_manager`, `tray_manager`, `local_notifier`, `protocol_handler`, `desktop_drop`.
- **Média** : `media_kit` (lecture), `webview_flutter` (navigateur Android), `fl_chart`, `qr_flutter`.
- **Natif Android** (Kotlin) : `EnginePlugin`, `SharePlugin`, `SnifferPlugin`, `MainActivity` dans `android/app/src/main/kotlin/com/downloader/tapload/`.
- **Binaires Windows** dans `bin/` : `yt-dlp.exe`, `ffmpeg.exe`, `ffprobe.exe`, `aria2c.exe`, `gobird.exe`. Ils sont vérifiés par empreinte au premier lancement (`lib/core/setup/`, `lib/core/services/binary/`).
- **Extension** : JavaScript sans bundler, Manifest V3, tests avec `node --test`.
- **Site vitrine** : Astro dans `site/`. **Film de lancement** : scripts Python dans `marketing/launch-film/`.

## 3. Carte du dépôt

```
lib/
  main.dart, app.dart        entrée ; `--showcase` lance une démo isolée (lib/showcase/)
  core/
    bootstrap/               démarrage, warm-up
    services/                serveur local, notifications, binaires, Tor, stats
    security/                auth du serveur local, appairage des navigateurs
    download/                file, chemins, politiques d'URL, cookies, parsing yt-dlp
    android/                 ponts vers les plugins Kotlin, partage, cookies
    plugins/                 gestionnaire, catalogue, plugins intégrés (builtin/)
    design_system/, theme/   habillages (DesignSkin), presets de thème
    ui/                      shell, barre latérale, réglages, lecteur, mobile
    router/app_router.dart   routes GoRouter
    setup/                   téléchargement et vérification des dépendances
  features/<nom>/{domain,data,presentation}/
    downloader/              cœur : dépôt, sources yt-dlp / gallery-dl / Kick
    archive/                 Archive TikTok
    transfer/                Envoi local
    browser/                 navigateur intégré Android et capture de flux
    designs/                 les huit habillages (104 fichiers)
    docs/                    tutoriels des réglages
    onboarding/, stats/, x_feed/
  l10n/                      ARB en, fr, ar et code généré
extension/shared/            SOURCE des extensions
extension/chrome|firefox/    copies GÉNÉRÉES, ne pas modifier
android/, windows/           projets natifs
test/                        185 fichiers *_test.dart, 26 tests d'extension .cjs
tool/                        scripts : build extension, couverture, packaging
installer/, release/         Inno Setup, empreintes SHA-256
site/, marketing/            site Astro, film de lancement
docs/                        ARCHITECTURE.md, superpowers/{specs,plans}/
```

Environ 447 fichiers Dart dans `lib/`.

Le reste à la racine (`AGENTS.md`, `PROJECT.md`, `ROADMAP.md`, `_mc/`, `_requirements/`, `_knowledge/`, `framework/`, `.claude/agents/`, `version.json`) appartient à l'outillage Master Console, pas au produit. `PROJECT.md` et `ROADMAP.md` sont des gabarits vides.

### Routes

`/` (téléchargements), `/browse`, `/stats`, `/transfer`, `/archive`, `/settings` et ses sous-pages : `general`, `output`, `advanced`, `performance`, `system`, `appearance`, `plugins`, `smart_organizer`, `docs`.

## 4. Flux de données

```
Extension (MV3)  ──WebSocket──►  LocalServerService (127.0.0.1:6969)
Partage Android  ──────────────►        │
                                        ▼
                         DownloaderRepositoryImpl (file, persistance, choix du moteur)
                                        │
                     yt-dlp / gallery-dl (extraction) → aria2c (récupération) → ffmpeg (mux)
```

- L'extension ne parle jamais à `yt-dlp`. Elle envoie l'URL de l'onglet à l'app, qui met le téléchargement en file et renvoie la progression (`PROGRESS`, limitée en débit).
- **Appairage** : l'extension envoie `HELLO`. Sans jeton valide, le serveur répond `AUTH_FAILED pairing_required`, l'extension envoie `PAIR_REQUEST`, et l'utilisateur compare un **code à 4 chiffres** puis approuve **dans l'app**. Aucun message réseau ne peut approuver à sa place. Seules les origines d'extension peuvent s'appairer, pas les pages web. Limites : 3 demandes par heure, pause de 10 minutes après une révocation. Le jeton manuel reste disponible dans une section Avancé. Code : `lib/core/security/pairing_coordinator.dart`, `lib/core/services/extension_pairing_contract.dart`.
- Port par défaut 6969 (`AppSettings.serverPort`), redémarrage requis après changement.
- Fichiers clés : `lib/core/services/local_server_service.dart`, `lib/features/downloader/data/repositories/downloader_repository_impl.dart`, `lib/features/downloader/data/sources/`.

## 5. Plugins

Catalogue : `site/plugin-catalog.json` (chargé comme asset au démarrage). Seul `core_downloads` est actif par défaut.

- Fonctions : `x_browser` (Android), `tiktok_archives`, `statistics`, `device_transfer`, `chrome_extension` et `firefox_extension` (Windows).
- Plugins intégrés (`lib/core/plugins/builtin/`) : `auto_rename`, `smart_organizer`, `safe_filename`, `date_prefix`, `sidecar_cleanup`, `open_folder` (Windows).

Les plugins s'accrochent au début, à la fin ou à l'échec d'un téléchargement. Ils ne sont pas sur le chemin critique.

## 6. Design

Huit habillages enregistrés dans `lib/features/designs/design_skins.dart` : `signal` (défaut sur bureau), `porcelaine`, `pastille`, `studio`, `terminal`, `nocturne`, `oled` (défaut sur Android), `ios`. Chacun a ses pages, ses illustrations d'état vide (rendues dans Blender, `assets/designs/`) et, depuis la v1.0.34, son écran de démarrage animé avec un son optionnel (`assets/sounds/splash/`).

Les jetons de base (couleurs, typographie Inter et JetBrains Mono, espacements, rayons) sont dans `DESIGN.md`. Les couleurs de l'extension suivent en direct le thème du bureau.

Niveau attendu : design soigné, riche en animation, vérifié sur l'émulateur Android avec captures avant d'être annoncé comme terminé.

## 7. Commandes

`flutter` n'est pas dans le PATH. Appeler `<flutter.sdk>\bin\flutter.bat`, avec `flutter.sdk` lu dans `android/local.properties`.

Vérifications, identiques à la CI :

```
dart format lib/ test/ tool/
flutter analyze --no-fatal-infos
flutter test                              # un fichier : flutter test test/<chemin>_test.dart
node --test "test/extension/*.cjs"
flutter test --coverage
dart run tool/check_coverage.dart --min 30 coverage/lcov.info
```

- Tests `live` (réseau réel) ignorés par défaut : `flutter test --run-skipped -t live`.
- Extensions : `dart run tool/build_extension.dart`, puis `dart run tool/check_extension_contract.dart`.
- APK : `flutter build apk --release --target-platform android-arm64`.
- Windows : `powershell -ExecutionPolicy Bypass -File tool/package_windows.ps1` (ajouter `-PortableOnly` pour le zip seul).
- Bureau en développement : `flutter run -d windows`.

## 8. Règles du dépôt

1. **Extensions** : modifier `extension/shared/` uniquement, puis régénérer et vérifier le contrat.
2. **Textes visibles** : dans `lib/l10n/app_en.arb`, `app_fr.arb` et `app_ar.arb`, jamais en dur.
3. **Version** : ne pas toucher à `pubspec.yaml` à la main. À chaque push sur `main`, la CI incrémente la version, crée le tag et publie la release. Ne jamais commencer un message de commit par `chore(release):`, la CI ignore ces commits.
4. **Analyse** : garder `--no-fatal-infos`, l'analyse remonte encore des infos. Ne pas durcir `analysis_options.yaml` au passage.
5. **Style Dart** : suivre le fichier modifié, types explicites, pas de `catch` vide (journaliser avec `LoggerService`).
6. **Tests** : pas de longs timers réels, simuler les canaux natifs et le serveur local.
7. **Secrets** : ne jamais commiter `.env`, les clés `AMO_JWT_*`, ni un `.xpi` signé. Modèle : `.env.example`.
8. **Commits** : style conventionnel en anglais (`feat(scope): …`, `fix(scope): …`). Branches `feat/…` ou `fix/…`, PR vers `main`.
9. **Langue de travail** : échanges en français ; code, identifiants et commits en anglais.

## 9. CI

`.github/workflows/ci.yml`, sur push vers `main`, pull request et lancement manuel :

1. Analyse et tests (Ubuntu) : format, analyse, tests avec couverture, tests d'extension, plancher de couverture de **30 %**.
2. Extensions : génération, contrat, validité MV3, zip Chrome.
3. Build Windows (installeur, portable, extensions embarquées, gobird, bundle Tor, empreintes) et APK Android.
4. Sur push vers `main` seulement : incrément de version, tag, release GitHub, signature Firefox.

## 10. État actuel

- Livré récemment : v1.0.31 refonte des plugins et retrait de l'IA ; v1.0.32 démarrage automatique réel, avertissement quand les cookies du navigateur sont illisibles ; v1.0.33 sélection « Auto » réelle du navigateur pour les cookies ; v1.0.34 écran de démarrage animé par design.
- Non publié dans `CHANGELOG.md` : section Docs, appairage par code, liste des navigateurs appairés, extension 2.2.x.
- Branche locale `feat/design-splash` : fusionnée (PR #48). `main` local est à mettre à jour depuis `origin/main`.
- PR Dependabot ouvertes : #43 `go_router` 18, #44 `crypto`, #45 `cached_network_image` 4, #46 `flutter_riverpod` 3, #47 `window_manager` 0.7. Les numéros 43, 45, 46 et 47 sont des montées de version majeures, à traiter une par une.
- Spécifications et plans passés : `docs/superpowers/specs/` et `docs/superpowers/plans/`.

## 11. Pièges connus

- **Gabarits vides.** `PROJECT.md` et `ROADMAP.md` ne décrivent pas le produit ; `CHANGELOG.md` cite encore un plancher de couverture de 20 % dans une entrée ancienne (la CI exige 30 %).
- **Cookies Chrome** : sous Windows, les navigateurs Chromium récents chiffrent leurs cookies d'une façon que `yt-dlp` ne lit pas toujours. Le mode « Auto » saute les navigateurs illisibles et préfère Firefox.
- **TikTok** : distinguer une vidéo privée ou supprimée (code 10204) d'une limitation par IP ou d'un captcha. Les vidéos définitivement indisponibles sont purgées.
- **Windows** : chemins longs lors de la suppression de worktrees ; écrire les fichiers avec un outil plutôt qu'avec `echo` ou un heredoc.
- **Android** : si le build échoue, comparer `flutter --version` avec la CI avant de toucher à Gradle.
- **Mode vitrine** (`--showcase`) : le réseau y est restreint et les préférences sont volatiles. Ce chemin doit rester avant l'initialisation des préférences dans `lib/main.dart`.
