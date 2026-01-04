import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/movie_model.dart';
import 'package:movie_app/core/constants/tmdb.dart';
import 'package:movie_app/widgets/view_movie_tile.dart';

class DiscoverFetchedTile extends StatelessWidget {
  final List<Movie> movies;

  const DiscoverFetchedTile({
    super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,          // ✅ three per row
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,     // poster aspect
      ),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ViewMovieTile(movie: movie),
              ),
            );
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6), // 🔹 slight rounding
            child: Container(
              color: Colors.grey.shade900,
              child: movie.posterPath.isNotEmpty
                  ? Image.network(
                      '${TMDB.imageBaseUrl}${movie.posterPath}',
                      fit: BoxFit.cover,
                    )
                  : const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.white54,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
