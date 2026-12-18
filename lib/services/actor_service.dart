
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/actor.dart';
import '../models/actor_detail.dart';
import '../models/movie_credit.dart';

class ActorService {
  static const String baseUrl = 'https://api.themoviedb.org/3';

  // API Key TMDB (v3 auth).
  static const String _apiKey = 'fa6bb71b11566a088273fe79bad7d386';

  // Mengambil data dari TMDB API.
  Future<Map<String, dynamic>> _getJson(
    String path, {
    Map<String, String> params = const {},
    String language = 'id-ID',
  }) async {
    if (_apiKey.trim().isEmpty ||
        _apiKey == 'MASUKKAN_API_KEY_BARU') {
      throw Exception(
        'Masukkan API Key TMDB di actor_service.dart.',
      );
    }

    final uri = Uri.https(
      'api.themoviedb.org',
      path,
      {
        'api_key': _apiKey,
        'language': language,
        ...params,
      },
    );

    final response = await http
        .get(uri)
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception(
        'Permintaan TMDB gagal. Kode HTTP: ${response.statusCode}',
      );
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  // Mengambil daftar aktor populer.
  Future<List<Actor>> getPopularActors() async {
    final data = await _getJson('/3/person/popular');
    final List results = data['results'];

    return results
        .map((item) => Actor.fromJson(item))
        .toList();
  }

  // Mencari aktor berdasarkan nama.
  Future<List<Actor>> searchActors(String query) async {
    final data = await _getJson(
      '/3/search/person',
      params: {'query': query},
    );

    final List results = data['results'];

    return results
        .map((item) => Actor.fromJson(item))
        .where(
          (actor) =>
              actor.profilePath != null &&
              actor.profilePath!.isNotEmpty,
        )
        .toList();
  }

  // Mengambil informasi detail aktor.
  // Jika biografi bahasa Indonesia kosong,
  // aplikasi akan mencoba mengambil versi bahasa Inggris.
  Future<ActorDetail> getActorDetail(int actorId) async {
    var data = await _getJson('/3/person/$actorId');

    var actor = ActorDetail.fromJson(data);

    if (actor.biography == null ||
        actor.biography!.trim().isEmpty) {
      data = await _getJson(
        '/3/person/$actorId',
        language: 'en-US',
      );

      actor = ActorDetail.fromJson(data);
    }

    return actor;
  }

  // Mengambil daftar film dan serial aktor.
  Future<List<MovieCredit>> getActorCredits(int actorId) async {
    final data = await _getJson(
      '/3/person/$actorId/combined_credits',
    );

    final List results = data['cast'];

    final credits = results
        .map((item) => MovieCredit.fromJson(item))
        .where((movie) => movie.posterPath != null)
        .toList();

    credits.sort(
      (a, b) => b.rating.compareTo(a.rating),
    );

    return credits;
  }
}
