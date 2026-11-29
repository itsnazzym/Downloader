import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/core/download/cookie_browser_args.dart';

void main() {
  group('CookieBrowserArgs', () {
    tearDown(CookieBrowserArgs.resetUnreadable);

    test('uses the requested browser when provided', () {
      expect(CookieBrowserArgs.resolve('chrome'), 'chrome');
      expect(CookieBrowserArgs.ytDlpArgs('edge'), [
        '--cookies-from-browser',
        'edge',
      ]);
    });

    test('falls back to firefox when browser is missing or auto', () {
      expect(CookieBrowserArgs.resolve(null), 'firefox');
      expect(CookieBrowserArgs.resolve(''), 'firefox');
      expect(CookieBrowserArgs.resolve('auto'), 'firefox');
    });
    test('stops passing a browser whose cookies were unreadable', () {
      CookieBrowserArgs.markUnreadable('Chrome');
      expect(CookieBrowserArgs.ytDlpArgs('chrome'), isEmpty);
      expect(CookieBrowserArgs.ytDlpArgs('firefox'), [
        '--cookies-from-browser',
        'firefox',
      ]);
    });
  });

  group('CookieBrowserArgs auto', () {
    test('picks the first readable installed browser', () {
      expect(
        CookieBrowserArgs.pickAuto(
          installed: ['firefox', 'chrome'],
          isReadable: (b) => b != 'chrome',
        ),
        'firefox',
      );
      expect(
        CookieBrowserArgs.pickAuto(
          installed: ['chrome', 'edge'],
          isReadable: (b) => b == 'edge',
        ),
        'edge',
      );
    });

    test('returns null when no installed browser is readable', () {
      expect(
        CookieBrowserArgs.pickAuto(
          installed: ['chrome', 'edge'],
          isReadable: (_) => false,
        ),
        isNull,
      );
      expect(
        CookieBrowserArgs.pickAuto(installed: [], isReadable: (_) => true),
        isNull,
      );
    });

    test('prefers the browser whose cookies changed most recently', () {
      final stamps = {
        'firefox': DateTime(2026, 1, 1),
        'brave': DateTime(2026, 6, 1),
      };
      expect(
        CookieBrowserArgs.pickAuto(
          installed: ['firefox', 'brave'],
          isReadable: (_) => true,
          cookieStamp: (b) => stamps[b],
        ),
        'brave',
      );
      // No timestamps: installed order (Firefox first) decides.
      expect(
        CookieBrowserArgs.pickAuto(
          installed: ['firefox', 'brave'],
          isReadable: (_) => true,
          cookieStamp: (_) => null,
        ),
        'firefox',
      );
    });

    test('Chromium 127+ on Windows is app-bound encrypted, others are not', () {
      expect(CookieBrowserArgs.parseMajorVersion('158.0.8127.38'), 158);
      expect(CookieBrowserArgs.parseMajorVersion('garbage'), isNull);
      expect(
        CookieBrowserArgs.isAppBoundEncrypted('chrome', 158, windows: true),
        isTrue,
      );
      expect(
        CookieBrowserArgs.isAppBoundEncrypted('chrome', 126, windows: true),
        isFalse,
      );
      expect(
        CookieBrowserArgs.isAppBoundEncrypted('chrome', 158, windows: false),
        isFalse,
      );
      expect(
        CookieBrowserArgs.isAppBoundEncrypted('firefox', 158, windows: true),
        isFalse,
      );
      expect(
        CookieBrowserArgs.isAppBoundEncrypted('chrome', null, windows: true),
        isFalse,
      );
    });
  });
}
