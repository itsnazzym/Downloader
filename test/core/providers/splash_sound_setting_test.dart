import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/core/theme/design_spec.dart';
import 'package:tapload/core/ui/setup/splash_sound.dart';

void main() {
  test('the splash sound is off by default and persists', () async {
    SharedPreferences.setMockInitialValues({});
    initPrefs(await SharedPreferences.getInstance());
    final n = SettingsNotifier();
    expect(n.state.splashSound, isFalse);

    n.setSplashSound(true);
    expect(n.state.splashSound, isTrue);
    expect(SettingsNotifier().state.splashSound, isTrue);
  });

  test('every design has its intro and landing sounds', () {
    for (final spec in DesignSpec.all) {
      for (final part in SplashSoundPart.values) {
        final path = SplashSound.asset(spec.id, part);
        expect(File(path).existsSync(), isTrue, reason: path);
      }
    }
  });
}
