import 'package:flutter_test/flutter_test.dart';
import 'package:tapload/features/archive/domain/entities/tiktok_archive_catalog.dart';
import 'package:tapload/features/archive/presentation/providers/tiktok_archive_provider.dart';

TikTokArchiveItem _video(
  String id, {
  bool favorite = true,
  bool liked = false,
  List<String> collectionIds = const [],
  String? collectionName,
}) => TikTokArchiveItem(
  id: id,
  url: 'https://www.tiktok.com/@a/video/$id',
  date: DateTime(2026, 1, 1),
  isFavorite: favorite,
  isLiked: liked,
  collectionIds: collectionIds,
  collectionName: collectionName,
);

void main() {
  test('virtual collections are counted like their filter, not by name', () {
    final videos = [
      _video('1'), // unclassified favorite
      _video('2', liked: true), // unclassified + liked
      _video('3', collectionIds: ['c1'], collectionName: 'Chats'),
      _video('4', favorite: false, liked: true, collectionName: 'Vidéos Likées'),
    ];
    final collections = [
      const TikTokCollectionItem(name: 'Favoris non classés', videoCount: 0),
      const TikTokCollectionItem(id: 'c1', name: 'Chats', videoCount: 0),
      const TikTokCollectionItem(name: 'Vidéos Likées', videoCount: 0),
    ];

    final counts = {
      for (final c in TikTokArchiveNotifier.recountCollections(videos, collections))
        c.name: c.videoCount,
    };

    expect(counts['Favoris non classés'], 2);
    expect(counts['Chats'], 1);
    expect(counts['Vidéos Likées'], 2);
  });
}
