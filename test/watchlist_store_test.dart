import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cinepick/movie.dart';
import 'package:cinepick/services/watchlist_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('saves movies and watched status across store instances', () async {
    SharedPreferences.setMockInitialValues({});
    final firstStore = WatchlistStore();
    await firstStore.load();

    const movie = Movie(
      id: 42,
      title: 'Contoh Film',
      overview: 'Sinopsis',
      posterPath: null,
      rating: 8.5,
      releaseDate: '2026-01-01',
    );

    await firstStore.toggle(movie);
    await firstStore.setWatched(movie.id, true);

    final restoredStore = WatchlistStore();
    await restoredStore.load();

    expect(restoredStore.contains(movie.id), isTrue);
    expect(restoredStore.isWatched(movie.id), isTrue);
  });
}
