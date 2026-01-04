import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_app/core/constants/movie_crdits.dart';
import 'package:movie_app/core/constants/movie_model.dart';
import 'package:movie_app/core/constants/tmdb.dart';
import 'package:movie_app/models/crew.dart';
import 'package:movie_app/models/tv_creator.dart';

class MovieApiService {
  static const _headers = {
    'Authorization': 'Bearer ${TMDB.token}',
    'Content-Type': 'application/json',
  };

  // 🔹 Generic GET helper
  Future<Map<String, dynamic>> _get(String endpoint) async {
    final response = await http.get(
      Uri.parse('${TMDB.baseUrl}$endpoint'),
      headers: _headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Request failed: $endpoint');
    }

    return json.decode(response.body);
  }

  // 🔹 Generic list parser
  Future<List<Movie>> _getMovieList(String endpoint) async {
    final data = await _get(endpoint);
    return (data['results'] as List).map((e) => Movie.fromJson(e)).toList();
  }

  // 1️⃣ Popular Movies
  Future<List<Movie>> getPopularMovies() {
    return _getMovieList('/movie/popular');
  }

  // 2️⃣ Popular TV Series (FIXED endpoint)
  Future<List<Movie>> getPopularSeries() {
    return _getMovieList('/tv/popular');
  }

  // 3️⃣ Similar Movies
  Future<List<Movie>> getSimilarMovies(int movieId) {
    return _getMovieList('/movie/$movieId/similar');
  }

  // 4️⃣ Movie Details
  Future<Movie> getMovieDetails(int movieId) async {
    final data = await _get('/movie/$movieId');
    return Movie.fromJson(data);
  }

  Future<Movie> getSeriesDetails(int movieId) async {
    final data = await _get('/tv/$movieId');
    return Movie.fromJson(data);
  }

  Future<List<Movie>> getFeaturedMovies() {
    return _getMovieList('/movie/top_rated');
  }

  Future<List<Movie>> getFeaturedSeries() {
    return _getMovieList('/tv/top_rated');
  }

  // 5️⃣ Movie title logo (PNG)
  Future<String?> getMovieTitleLogo(int movieId) async {
    final data = await _get('/movie/$movieId/images');
    final logos = data['logos'] as List;

    if (logos.isEmpty) return null;

    final logo = logos.firstWhere(
      (l) => l['iso_639_1'] == 'en',
      orElse: () => logos.first,
    );

    return logo['file_path'];
  }

  Future<String?> getTvTitleLogo(int movieId) async {
    final data = await _get('/tv/$movieId/images');
    final logos = data['logos'] as List;

    if (logos.isEmpty) return null;

    final logo = logos.firstWhere(
      (l) => l['iso_639_1'] == 'en',
      orElse: () => logos.first,
    );

    return logo['file_path'];
  }

  Future<MovieCredits> fetchMovieCredits(int id) async {
    final data = await _get('/movie/$id/credits');
    return MovieCredits.fromJson(data);
  }

  Future<MovieCredits> fetchTvCredits(int id) async {
    final data = await _get('/tv/$id/credits');
    return MovieCredits.fromJson(data);
  }

  Crew? getDirector(List<Crew> crew) {
    try {
      return crew.firstWhere((c) => c.job == 'Director');
    } catch (_) {
      return null;
    }
  }
  Future<TvDetails> fetchTvDetails(int id) async {
  final data = await _get('/tv/$id');
  return TvDetails.fromJson(data);
}

  
}
