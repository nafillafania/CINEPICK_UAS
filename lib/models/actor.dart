
class Actor {
  final int id;
  final String name;
  final String? profilePath;
  final String? knownForDepartment;
  final double popularity;

  Actor({
    required this.id,
    required this.name,
    this.profilePath,
    this.knownForDepartment,
    required this.popularity,
  });

  factory Actor.fromJson(Map<String, dynamic> json) {
    return Actor(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      profilePath: json['profile_path'],
      knownForDepartment: json['known_for_department'],
      popularity: (json['popularity'] ?? 0).toDouble(),
    );
  }

  String? get profileUrl {
    if (profilePath == null) return null;

    return 'https://image.tmdb.org/t/p/w500$profilePath';
  }
}
