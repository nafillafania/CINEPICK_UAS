import 'package:flutter/material.dart';

import '../services/favorites_store.dart';
import '../services/watchlist_store.dart';
import '../widgets/common_states.dart';
import '../widgets/movie_card.dart';
import '../widgets/movie_poster.dart';
import 'movie_detail_page.dart';

class WatchlistPage extends StatefulWidget {
  final FavoritesStore favorites;
  final WatchlistStore watchlist;

  const WatchlistPage({
    super.key,
    required this.favorites,
    required this.watchlist,
  });

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> {
  bool _showWatched = false;

  Future<void> _updateWatched(int movieId, bool watched) async {
    try {
      await widget.watchlist.setWatched(movieId, watched);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Status film gagal disimpan: $error')),
      );
    }
  }

  Future<void> _removeMovie(int movieId) async {
    final entry = widget.watchlist.items.firstWhere(
      (item) => item.movie.id == movieId,
    );
    try {
      await widget.watchlist.toggle(entry.movie);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Film gagal dihapus dari daftar: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Daftar Tontonan')),
    body: AnimatedBuilder(
      animation: widget.watchlist,
      builder: (context, _) {
        if (!widget.watchlist.isLoaded) {
          return const Center(child: CircularProgressIndicator());
        }

        final entries = widget.watchlist.items
            .where((entry) => entry.watched == _showWatched)
            .toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: false,
                    icon: Icon(Icons.schedule_rounded),
                    label: Text('Belum ditonton'),
                  ),
                  ButtonSegment(
                    value: true,
                    icon: Icon(Icons.check_circle_outline_rounded),
                    label: Text('Sudah ditonton'),
                  ),
                ],
                selected: {_showWatched},
                onSelectionChanged: (selection) {
                  setState(() => _showWatched = selection.first);
                },
              ),
            ),
            Expanded(
              child: entries.isEmpty
                  ? EmptyState(
                      title: _showWatched
                          ? 'Belum ada film yang ditonton'
                          : 'Daftar tontonan masih kosong',
                      message: _showWatched
                          ? 'Film yang sudah ditonton akan muncul di sini.'
                          : 'Tekan ikon bookmark pada film untuk menyimpannya.',
                      icon: _showWatched
                          ? Icons.check_circle_outline_rounded
                          : Icons.bookmark_border_rounded,
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                      itemCount: entries.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        return Card(
                          color: cineCard,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MovieDetailPage(
                                  movie: entry.movie,
                                  favorites: widget.favorites,
                                  watchlist: widget.watchlist,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                children: [
                                  MoviePoster(
                                    movie: entry.movie,
                                    width: 72,
                                    height: 106,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.movie.title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.star_rounded,
                                              color: Colors.amber,
                                              size: 17,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              entry.movie.rating
                                                  .toStringAsFixed(1),
                                              style: const TextStyle(
                                                color: Colors.white70,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        TextButton.icon(
                                          onPressed: () => _updateWatched(
                                            entry.movie.id,
                                            !entry.watched,
                                          ),
                                          icon: Icon(
                                            entry.watched
                                                ? Icons.undo_rounded
                                                : Icons.check_rounded,
                                          ),
                                          label: Text(
                                            entry.watched
                                                ? 'Belum ditonton'
                                                : 'Tandai ditonton',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Hapus dari daftar tontonan',
                                    onPressed: () =>
                                        _removeMovie(entry.movie.id),
                                    icon: const Icon(
                                      Icons.delete_outline_rounded,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    ),
  );
}
