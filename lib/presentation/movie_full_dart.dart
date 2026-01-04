import 'package:movie_app/core/constants/movie_crdits.dart';
import 'package:movie_app/core/constants/movie_model.dart';

class MovieFullData {
  final Movie movie;
  final MovieCredits credits;

  MovieFullData({
    required this.movie,
    required this.credits,
  });
}
