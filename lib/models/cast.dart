class Cast {
  Cast({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    this.profilePath,
    required this.castId,
    required this.character,
    required this.creditId,
    required this.order,
  });

  bool adult;
  int gender;
  int id;
  String knownForDepartment;
  String name;
  String originalName;
  double popularity;
  String? profilePath;
  int castId;
  String character;
  String creditId;
  int order;

  String get fullProfilePath {
    if (profilePath != null && profilePath!.isNotEmpty) {
      return 'https://image.tmdb.org/t/p/w500$profilePath';
    }

    return 'https://via.placeholder.com/300x450?text=No+Image';
  }

  factory Cast.fromMap(Map<String, dynamic> json) => Cast(
    adult: json["adult"] ?? false,
    gender: json["gender"] ?? 0,
    id: json["id"] ?? 0,
    knownForDepartment: json["known_for_department"] ?? '',
    name: json["name"] ?? '',
    originalName: json["original_name"] ?? '',
    popularity: (json["popularity"] ?? 0).toDouble(),
    profilePath: json["profile_path"],
    castId: json["cast_id"] ?? 0,
    character: json["character"] ?? '',
    creditId: json["credit_id"] ?? '',
    order: json["order"] ?? 0,
  );
}
