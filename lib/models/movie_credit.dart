
class MovieCredit {
  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? releaseDate;
  final double rating;
  final String mediaType;

  MovieCredit({
    required this.id,
    required this.title,
    this.overview,
    this.posterPath,
    this.releaseDate,
    required this.rating,
    required this.mediaType,
  });

  factory MovieCredit.fromJson(Map<String, dynamic> json) {
    return MovieCredit(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? 'Unknown',
      overview: json['overview'],
      posterPath: json['poster_path'],
      releaseDate: json['release_date'] ?? json['first_air_date'],
      rating: (json['vote_average'] ?? 0).toDouble(),
      mediaType: json['media_type'] ?? 'movie',
    );
  }

  String? get posterUrl {
    if (posterPath == null) return null;
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }
}
