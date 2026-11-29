import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tapload/core/providers/settings_provider.dart';
import 'package:tapload/features/downloader/presentation/providers/downloader_provider.dart';

import '../../visual/visual_fakes.dart';

const _url = 'https://www.youtube.com/watch?v=dQw4w9WgXcQ';

Future<(ProviderContainer, FakeDownloaderRepository)> _setup({
  required bool autoStart,
}) async {
  SharedPreferences.setMockInitialValues({'auto_start': autoStart});
  initPrefs(await SharedPreferences.getInstance());
  final repo = FakeDownloaderRepository([]);
  final container = ProviderContainer(
    overrides: [
      downloaderRepositoryProvider.overrideWithValue(repo),
      persistenceServiceProvider.overrideWithValue(FakePersistence()),
    ],
  );
  addTearDown(container.dispose);
  container.listen(downloadListProvider, (_, _) {});
  for (var i = 0; i < 10; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
  return (container, repo);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('auto start on: a new download starts at once', () async {
    final (container, repo) = await _setup(autoStart: true);
    await container.read(downloadListProvider.notifier).startDownload(_url);
    expect(repo.startCalls, 1);
    expect(repo.holdCalls, 0);
  });

  test('auto start off: a new download is held, not started', () async {
    final (container, repo) = await _setup(autoStart: false);
    await container.read(downloadListProvider.notifier).startDownload(_url);
    expect(repo.startCalls, 0);
    expect(repo.holdCalls, 1);
  });

  test('auto start off: an explicit start still starts', () async {
    final (container, repo) = await _setup(autoStart: false);
    await container
        .read(downloadListProvider.notifier)
        .startDownload(_url, startImmediately: true);
    expect(repo.startCalls, 1);
    expect(repo.holdCalls, 0);
  });
}
