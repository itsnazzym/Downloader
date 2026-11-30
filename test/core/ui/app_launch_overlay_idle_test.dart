import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/bootstrap/app_warmup_provider.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/core/services/local_server_service.dart';
import 'package:tapload/core/setup/dependency_bootstrap_provider.dart';
import 'package:tapload/core/ui/setup/app_launch_overlay.dart';
import 'package:tapload/core/ui/setup/design_splash.dart';

// "Continue anyway" starts the local server; a real one leaves an idle timer.
class _FakeServer extends LocalServerService {
  _FakeServer(super.ref);
  @override
  Future<void> start() async {}
}

void main() {
  testWidgets('the launch overlay stops scheduling frames once dismissed', (
    tester,
  ) async {
    // The overlay reads the splash-sound setting; the app loads prefs first.
    SharedPreferences.setMockInitialValues({});
    initPrefs(await SharedPreferences.getInstance());
    final container = ProviderContainer(
      overrides: [
        appWarmupProvider.overrideWith(
          (ref) => AppWarmupNotifier(ref, autoStart: false),
        ),
        dependencyBootstrapProvider.overrideWith(
          (ref) => DependencyBootstrapNotifier.ready(),
        ),
        localServerServiceProvider.overrideWith(_FakeServer.new),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: AppLaunchOverlay(libraryReady: true)),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    container.read(appWarmupProvider.notifier).continueAnyway();
    await tester.pump();
    // The design splash plays its whole intro, then its exit.
    for (var i = 0; i < 160; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }

    expect(find.byType(DesignSplash), findsNothing);
    // An idle window must not keep the raster thread busy.
    expect(tester.binding.hasScheduledFrame, isFalse);
  });
}
