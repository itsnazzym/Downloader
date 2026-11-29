import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/downloader/presentation/views/download_view.dart';
import '../ui/app_shell.dart';
import '../ui/settings/general_settings_view.dart';
import '../ui/settings/settings_hub_view.dart';
import '../../features/browser/x_browser_view.dart';
import '../ui/settings/output_settings_view.dart';
import '../ui/settings/advanced_settings_view.dart';
import '../ui/settings/performance_settings_view.dart';
import '../ui/settings/system_settings_view.dart';
import '../ui/settings/appearance_settings_view.dart';
import '../ui/settings/plugins_settings_view.dart';
import '../ui/settings/smart_organizer_settings_view.dart';
import '../../features/docs/presentation/docs_settings_view.dart';
import '../../features/stats/presentation/views/stats_view.dart';
import '../../features/transfer/presentation/transfer_view.dart';
import '../../features/archive/presentation/views/tiktok_archive_view.dart';
import '../../features/archive/presentation/views/widgets/tiktok_account_bar.dart';
import '../ui/plugin_route_gate.dart';
import '../ui/shell/designed_page.dart';

// Keys for navigation
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return AppShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.home,
              fallback: DownloadView(),
            ),
          ),
          GoRoute(
            path: '/browse',
            builder: (context, state) {
              final initialUrl = state.extra as String?;
              return PluginRouteGate(
                pluginId: 'x_browser',
                child: XBrowserView(initialUrl: initialUrl),
              );
            },
          ),
          GoRoute(
            path: '/stats',
            builder: (context, state) => const PluginRouteGate(
              pluginId: 'statistics',
              child: DesignedPage(
                route: DesignRoute.stats,
                fallback: StatsView(),
              ),
            ),
          ),
          GoRoute(
            path: '/transfer',
            builder: (context, state) => const PluginRouteGate(
              pluginId: 'device_transfer',
              child: DesignedPage(
                route: DesignRoute.transfer,
                fallback: TransferView(),
              ),
            ),
          ),
          GoRoute(
            path: '/archive',
            builder: (context, state) => const PluginRouteGate(
              pluginId: 'tiktok_archives',
              child: TikTokAccountScope(
                child: DesignedPage(
                  route: DesignRoute.archive,
                  fallback: TikTokArchiveView(),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: AdaptiveSettingsHome(),
            ),
          ),
          GoRoute(
            path: '/settings/general',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: GeneralSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/output',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: OutputSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/advanced',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: AdvancedSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/performance',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: PerformanceSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/system',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: SystemSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/appearance',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: AppearanceSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/plugins',
            builder: (context, state) => DesignedPage(
              route: DesignRoute.settings,
              fallback: PluginsSettingsView(
                pluginId: state.uri.queryParameters['plugin'],
              ),
            ),
          ),
          GoRoute(
            path: '/settings/smart_organizer',
            builder: (context, state) => const DesignedPage(
              route: DesignRoute.settings,
              fallback: SmartOrganizerSettingsView(),
            ),
          ),
          GoRoute(
            path: '/settings/docs',
            builder: (context, state) => DesignedPage(
              route: DesignRoute.settings,
              fallback: DocsSettingsView(
                tutorialId: state.uri.queryParameters['t'],
              ),
            ),
          ),
        ],
      ),
    ],
  );
});
