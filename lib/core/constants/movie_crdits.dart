import 'package:movie_app/models/cast.dart';
import 'package:movie_app/models/crew.dart';

class MovieCredits {
  final List<Cast> cast;
  final List<Crew> crew;

  MovieCredits({
    required this.cast,
    required this.crew,
  });

  factory MovieCredits.fromJson(Map<String, dynamic> json) {
    return MovieCredits(
      cast: (json['cast'] as List)
          .map((e) => Cast.fromJson(e))
          .toList(),
      crew: (json['crew'] as List)
          .map((e) => Crew.fromJson(e))
          .toList(),
    );
  }
}
