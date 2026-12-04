# Architecture

Short map of the Android and Windows app and the browser-extension bridge.

## Data flow

```
Browser extension (MV3)              Android share sheet / in-app browser
        │  WebSocket, paired                       │
        ▼                                          │
HttpServer.bind(loopbackIPv4)     default port 6969│
  LocalServerService              127.0.0.1 only   │
        │                                          │
        ▼                                          ▼
Riverpod DownloaderRepository  ◄───────────────────┘
        │
        ├─► yt-dlp / gallery-dl (extract)
        │         │
        │         ▼
        │       aria2c (fetch)
        │         │
        │         ▼
        │       FFmpeg (mux / convert)
        │
        └─► optional gobird (X Feed only, experimental)
```

The extension never talks to yt-dlp. It sends the current tab URL (and optional X Feed requests) to the running desktop app, which queues downloads. On Windows the engines are bundled executables; on Android they run behind the `com.downloader.tapload/engine` platform channel (`lib/core/android/android_engine_bridge.dart`, `EnginePlugin.kt`).

## Local server

- Bind address is **IPv4 loopback** (`127.0.0.1`), never a public interface.
- Default port **6969** (`AppSettings.serverPort`); restart required after a change.
- WebSocket upgrade on the same port. Clients must send `HELLO` within two seconds or the socket is closed.
- **Pairing**: a `HELLO` without a valid token gets `AUTH_FAILED pairing_required`. The extension then sends `PAIR_REQUEST`, and the user compares a 4-digit code and approves **in the app UI**; no message can approve a request. Only extension origins can pair. Requests are rate-limited (3 per hour) and revoking a browser pauses new invitations for 10 minutes. A manual API token remains under Advanced in the popup. See `lib/core/security/pairing_coordinator.dart`, `lib/core/security/paired_browsers.dart` and `lib/core/services/extension_pairing_contract.dart`.
- Progress is broadcast back to connected extensions (`PROGRESS` payloads, throttled).
- Optional **X Feed**: `X_FEED_REQUEST` / `X_FEED_RESULT` (`lib/features/x_feed/`). Cookies are not allowed on that channel; gobird reads `auth_token` / `ct0` from a local Netscape heartbeat. Off by default — see `third_party/gobird/RISK_NOTICE.md`.

## App layers

State is **Riverpod**. Routing is **GoRouter** (`lib/core/router/app_router.dart`): `/`, `/browse`, `/stats`, `/transfer`, `/archive`, `/settings` (+ general, output, advanced, performance, system, appearance, plugins, smart_organizer, docs).

| Area | Location | Role |
|------|----------|------|
| Shell / settings / dock | `lib/core/ui/` | Window chrome, sidebar, floating dock, settings tiles, mobile shell |
| Local WS + binaries | `lib/core/services/` | Loopback server, notifications, yt-dlp updater, binary locator, Tor |
| Server auth + pairing | `lib/core/security/` | Token auth, extension pairing, paired browsers |
| Download pipeline helpers | `lib/core/download/` | Paths, cleanup, progress throttle, cookies, URL policy |
| Android bridges | `lib/core/android/` | Engine, share and sniffer channels to the Kotlin plugins |
| Design skins + themes | `lib/core/design_system/`, `lib/core/theme/` | `DesignSkin` registry, theme presets |
| Downloader feature | `lib/features/downloader/` | `domain` / `data` / `presentation` |
| TikTok Archive feature | `lib/features/archive/` | Export import, accounts, collections, vertical player |
| Local transfer feature | `lib/features/transfer/` | PC ↔ phone transfer on the LAN (QR code or IP) |
| In-app browser (Android) | `lib/features/browser/` | WebView with stream capture |
| Designs | `lib/features/designs/` | The eight skins (`design_skins.dart`) and their pages |
| Docs, onboarding, stats | `lib/features/docs/`, `onboarding/`, `stats/` | Settings tutorials, first run, statistics |
| X Feed feature | `lib/features/x_feed/` | gobird process + WS contract |
| l10n | `lib/l10n/` | ARB → `AppLocalizations` (en, fr, ar) |

Download sources (`yt-dlp`, `gallery-dl`, Kick, TikTok photo posts) live under `lib/features/downloader/data/sources/`. The repository (`DownloaderRepositoryImpl`) owns the queue, persistence, and engine selection.

## Extensions

`extension/shared/` is the source of truth. `dart run tool/build_extension.dart` copies it into `extension/chrome/` and `extension/firefox/` and writes manifests; `dart run tool/check_extension_contract.dart` verifies the copies. Firefox unlisted signing is CI-only (`AMO_JWT_*` GitHub secrets).

## Plugins

`lib/core/plugins/` — the catalog (`site/plugin-catalog.json`) lists optional features and built-in plugins that hook download start/complete/fail (Smart Organizer, auto rename, safe filename, date prefix, sidecar cleanup, open folder). Only core downloads is enabled by default. Not on the hot path for a normal yt-dlp download.
