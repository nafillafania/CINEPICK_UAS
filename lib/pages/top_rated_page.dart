import 'package:flutter/material.dart';

import '../movie.dart';
import '../movie_service.dart';
import '../services/favorites_store.dart';
import '../services/watchlist_store.dart';
import '../widgets/common_states.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_page.dart';

class TopRatedPage extends StatefulWidget {
  final FavoritesStore favorites;
  final WatchlistStore watchlist;

  const TopRatedPage({
    super.key,
    required this.favorites,
    required this.watchlist,
  });

  @override
  State<TopRatedPage> createState() => _TopRatedPageState();
}

class _TopRatedPageState extends State<TopRatedPage> {
  final MovieService _service = MovieService();
  late Future<List<Movie>> _moviesFuture;

  @override
  void initState() {
    super.initState();
    _moviesFuture = _service.fetchTopRatedMovies();
  }

  void _retry() {
    setState(() {
      _moviesFuture = _service.fetchTopRatedMovies();
    });
  }

  void _openDetails(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailPage(
          movie: movie,
          favorites: widget.favorites,
          watchlist: widget.watchlist,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Film Rating Tertinggi'),
      actions: [
        IconButton(
          onPressed: _retry,
          tooltip: 'Muat ulang',
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    body: FutureBuilder<List<Movie>>(
      future: _moviesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return ErrorState(
            message: snapshot.error.toString(),
            onRetry: _retry,
          );
        }

        final movies = snapshot.data ?? [];
        if (movies.isEmpty) {
          return const EmptyState(
            title: 'Belum ada data film',
            message: 'Coba muat ulang beberapa saat lagi.',
            icon: Icons.leaderboard_outlined,
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.57,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return MovieCard(
              movie: movie,
              favorites: widget.favorites,
              watchlist: widget.watchlist,
              onTap: () => _openDetails(movie),
            );
          },
        );
      },
    ),
  );
}
