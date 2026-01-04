import 'package:movie_app/models/genre.dart';

class Movie {
  final int id;
  final String title;
  final String posterPath;
  final String backdropPath;
  final double rating;
  final String releaseDate;
  final String firstAirDate;
  final int runtime;
  final int numberOfSeasons;
  final String overview;
  final String? titleLogoPath;
  final List<Genre> genres;

  Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.rating,
    required this.releaseDate,
    required this.firstAirDate,
    required this.runtime,
    required this.numberOfSeasons,
    required this.overview,
    this.titleLogoPath,
    required this.genres,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      rating: (json['vote_average'] ?? 0).toDouble(),
      releaseDate: json['release_date'] ?? '',
      firstAirDate: json['first_air_date'] ?? '',
      runtime: json['runtime'] ?? 0,
      numberOfSeasons: json['number_of_seasons'] ?? 0,
      overview: json['overview'] ?? '',
      genres: (json['genres'] as List<dynamic>?)
            ?.map((e) => Genre.fromJson(e))
            .toList()
        ?? [],
      titleLogoPath: null,
    );
  }

  String? get titleLogoUrl => titleLogoPath == null
      ? null
      : 'https://image.tmdb.org/t/p/w500$titleLogoPath';

  String get releaseYear => releaseDate.isNotEmpty
      ? releaseDate.split('-')[0]
      : firstAirDate.isNotEmpty
      ? firstAirDate.split('-')[0]
      : '--';
}
