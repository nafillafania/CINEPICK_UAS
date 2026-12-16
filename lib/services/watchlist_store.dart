import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../movie.dart';

class WatchlistEntry {
  final Movie movie;
  final bool watched;

  const WatchlistEntry({required this.movie, required this.watched});
}

class WatchlistStore extends ChangeNotifier {
  static const String _storageKey = 'cinepick_watchlist';
  final List<WatchlistEntry> _items = [];
  bool _isLoaded = false;

  List<WatchlistEntry> get items => List.unmodifiable(_items);
  bool get isLoaded => _isLoaded;

  bool contains(int movieId) => _items.any((item) => item.movie.id == movieId);

  bool isWatched(int movieId) =>
      _items.any((item) => item.movie.id == movieId && item.watched);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_storageKey);
      if (saved != null && saved.isNotEmpty) {
        final decoded = jsonDecode(saved);
        if (decoded is! List) {
          throw const FormatException(
            'Data daftar tontonan bukan sebuah list.',
          );
        }

        _items
          ..clear()
          ..addAll(
            decoded.whereType<Map<String, dynamic>>().map((entry) {
              final movieData = entry['movie'];
              if (movieData is! Map<String, dynamic>) {
                throw const FormatException(
                  'Data film di daftar tontonan tidak valid.',
                );
              }
              return WatchlistEntry(
                movie: Movie.fromStorage(movieData),
                watched: entry['watched'] == true,
              );
            }),
          );
      }
    } catch (error) {
      debugPrint('Gagal memuat daftar tontonan: $error');
      _items.clear();
    }

    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggle(Movie movie) async {
    final previousItems = List<WatchlistEntry>.of(_items);
    final index = _items.indexWhere((item) => item.movie.id == movie.id);
    if (index >= 0) {
      _items.removeAt(index);
    } else {
      _items.insert(0, WatchlistEntry(movie: movie, watched: false));
    }
    await _saveOrRestore(previousItems);
  }

  Future<void> setWatched(int movieId, bool watched) async {
    final index = _items.indexWhere((item) => item.movie.id == movieId);
    if (index < 0 || _items[index].watched == watched) return;

    final previousItems = List<WatchlistEntry>.of(_items);
    final entry = _items[index];
    _items[index] = WatchlistEntry(movie: entry.movie, watched: watched);
    await _saveOrRestore(previousItems);
  }

  Future<void> _saveOrRestore(List<WatchlistEntry> previousItems) async {
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode(
          _items
              .map(
                (entry) => {
                  'movie': entry.movie.toJson(),
                  'watched': entry.watched,
                },
              )
              .toList(),
        ),
      );
    } catch (_) {
      _items
        ..clear()
        ..addAll(previousItems);
      notifyListeners();
      rethrow;
    }
  }
}
