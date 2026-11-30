import 'dart:async';

import 'package:media_kit/media_kit.dart';

import '../../logger/logger_service.dart';

enum SplashSoundPart { intro, landing }

/// Plays the design's start-up sounds (assets/sounds/splash, made by
/// tool/gen_splash_sounds.dart). Off unless the user turned it on.
class SplashSound {
  Player? _player;

  static String asset(String designId, SplashSoundPart part) =>
      'assets/sounds/splash/${designId}_'
      '${part == SplashSoundPart.intro ? 'in' : 'out'}.wav';

  void play(String designId, SplashSoundPart part) {
    try {
      // Normally done after the first frame; the splash plays before that.
      MediaKit.ensureInitialized();
      final player = _player ??= Player();
      unawaited(
        player
            .open(Media('asset:///${asset(designId, part)}'))
            .catchError((Object e) => LoggerService.e('Splash sound', e)),
      );
    } catch (e) {
      LoggerService.e('Splash sound', e);
    }
  }

  /// Lets the landing sound finish (it outlasts the splash), then frees it.
  void dispose() {
    final player = _player;
    _player = null;
    if (player == null) return;
    Timer(const Duration(milliseconds: 1500), player.dispose);
  }
}
