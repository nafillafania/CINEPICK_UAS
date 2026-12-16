
class ActorDetail {
  final int id;
  final String name;
  final String? biography;
  final String? birthday;
  final String? placeOfBirth;
  final String? knownForDepartment;
  final String? profilePath;
  final double popularity;

  ActorDetail({
    required this.id,
    required this.name,
    this.biography,
    this.birthday,
    this.placeOfBirth,
    this.knownForDepartment,
    this.profilePath,
    required this.popularity,
  });

  factory ActorDetail.fromJson(Map<String, dynamic> json) {
    return ActorDetail(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'Unknown',
      biography: json['biography'],
      birthday: json['birthday'],
      placeOfBirth: json['place_of_birth'],
      knownForDepartment: json['known_for_department'],
      profilePath: json['profile_path'],
      popularity: (json['popularity'] ?? 0).toDouble(),
    );
  }

  String? get profileUrl {
    if (profilePath == null) return null;
    return 'https://image.tmdb.org/t/p/w500$profilePath';
  }
}
