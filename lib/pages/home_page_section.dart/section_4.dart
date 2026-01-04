import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/tmdb.dart';
import 'package:movie_app/core/constants/movie_model.dart';
import 'package:movie_app/widgets/view_series_tile.dart';

class SectionFour extends StatelessWidget {
  final List<Movie> movies;

  const SectionFour({
    super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 145,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ViewSeriesTile(movie: movie),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  height: 46,
                  width: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.grey.shade900,
                    image: movie.posterPath.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(
                              '${TMDB.imageBaseUrl}${movie.posterPath}',
                            ),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
