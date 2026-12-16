
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/actor.dart';
import '../models/actor_detail.dart';
import '../models/movie_credit.dart';

class ActorService {
  static const String baseUrl = 'https://api.themoviedb.org/3';

  static const String accessToken = String.fromEnvironment(
    'TMDB_ACCESS_TOKEN',
  );

  Future<Map<String, String>> get _headers async {
    if (accessToken.isEmpty) {
      throw Exception(
        'TMDB Access Token belum ditemukan. Jalankan aplikasi menggunakan secrets.json.',
      );
    }

    return {
      'Authorization': 'Bearer $accessToken',
      'accept': 'application/json',
    };
  }

  // Mengambil daftar aktor populer.
  Future<List<Actor>> getPopularActors() async {
    final response = await http.get(
      Uri.parse('$baseUrl/person/popular'),
      headers: await _headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results
          .map((item) => Actor.fromJson(item))
          .toList();
    } else {
      throw Exception(
        'Gagal mengambil data aktor: ${response.statusCode}',
      );
    }
  }

  // Mengambil informasi detail aktor.
  Future<ActorDetail> getActorDetail(int actorId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/person/$actorId'),
      headers: await _headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return ActorDetail.fromJson(data);
    } else {
      throw Exception(
        'Gagal mengambil detail aktor: ${response.statusCode}',
      );
    }
  }

  // Mengambil daftar film dan serial aktor.
  Future<List<MovieCredit>> getActorCredits(int actorId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/person/$actorId/combined_credits'),
      headers: await _headers,
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['cast'];

      final credits = results
          .map((item) => MovieCredit.fromJson(item))
          .where((movie) => movie.posterPath != null)
          .toList();

      credits.sort(
        (a, b) => b.rating.compareTo(a.rating),
      );

      return credits;
    } else {
      throw Exception(
        'Gagal mengambil film aktor: ${response.statusCode}',
      );
    }
  }
}
