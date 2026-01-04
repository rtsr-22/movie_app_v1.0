import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/movie_crdits.dart';
import 'package:movie_app/core/constants/movie_model.dart';
import 'package:movie_app/core/constants/tmdb.dart';
import 'package:movie_app/data/services/movie_api_service.dart';
import 'package:movie_app/models/tv_creator.dart';

class ViewSeriesTile extends StatefulWidget {
  final Movie movie;

  const ViewSeriesTile({super.key, required this.movie});

  @override
  State<ViewSeriesTile> createState() => _ViewSeriesTileState();
}

class _ViewSeriesTileState extends State<ViewSeriesTile> {
  late Future<Movie> _detailsFuture;
  late Future<String?> _logoFuture;
  late Future<MovieCredits> _creditsFuture;
  late Future<TvDetails> _tvDetailsFuture;

  @override
  void initState() {
    super.initState();
    final api = MovieApiService();

    _detailsFuture = api.getSeriesDetails(widget.movie.id);
    _logoFuture = api.getTvTitleLogo(widget.movie.id);
    _creditsFuture = api.fetchTvCredits(widget.movie.id);
    _tvDetailsFuture = api.fetchTvDetails(widget.movie.id);
  }

  TvCreator? getTvCreator(List<TvCreator> creators) {
    if (creators.isEmpty) return null;
    return creators.first;
  }

  String? _getBackdropUrl() {
    if (widget.movie.backdropPath.isNotEmpty) {
      return '${TMDB.imageBaseUrl}${widget.movie.backdropPath}';
    }
    if (widget.movie.posterPath.isNotEmpty) {
      return '${TMDB.imageBaseUrl}${widget.movie.posterPath}';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final backdropUrl = _getBackdropUrl();

    return Scaffold(
      backgroundColor: Colors.black87,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.navigate_before_outlined,
            color: Colors.white54,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Icon(Icons.share_outlined),
          SizedBox(width: 16),
          Icon(Icons.favorite_border),
          SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= BACKDROP + TITLE =================
            Stack(
              children: [
                // Backdrop
                backdropUrl != null
                    ? Image.network(
                        backdropUrl,
                        height: 230,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        height: 230,
                        color: Colors.grey.shade800,
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            color: Colors.white54,
                            size: 40,
                          ),
                        ),
                      ),

                // Gradient
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.85),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.6],
                      ),
                    ),
                  ),
                ),

                // Title logo / text
                Positioned(
                  bottom: 20,
                  left: 16,
                  right: 16,
                  child: FutureBuilder<String?>(
                    future: _logoFuture,
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data != null) {
                        return Image.network(
                          '${TMDB.imageBaseUrl}${snapshot.data}',
                          height: 48,
                          fit: BoxFit.contain,
                        );
                      }

                      return Text(
                        widget.movie.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ================= MOVIE DETAILS =================
            FutureBuilder<Movie>(
              future: _detailsFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  // Skeleton placeholder
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: const [
                        SizedBox(width: 50, height: 12),
                        SizedBox(width: 40, height: 12),
                        SizedBox(width: 60, height: 12),
                      ],
                    ),
                  );
                }

                final details = snapshot.data!;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'No of Seasons -${details.numberOfSeasons} ',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          details.firstAirDate.isNotEmpty
                              ? details.firstAirDate.split('-')[0]
                              : '--',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              details.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              height: 18,
                              width: 34,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.yellow,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'IMDb',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.only(left: 22, right: 22),
                      child: Text(
                        textAlign: TextAlign.justify,
                        details.overview,
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    SizedBox(width: 12),
                    if (details.genres.isNotEmpty)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Flexible(
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: details.genres.map((genre) {
                                return ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                      side: const BorderSide(
                                        color: Colors.white24,
                                      ),
                                    ),
                                  ),
                                  onPressed: () {},
                                  child: Text(
                                    genre.name,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      )
                    else
                      const SizedBox.shrink(),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 14, right: 14),
              child: Divider(thickness: 0.3, color: Colors.grey),
            ),
            SizedBox(height: 8),
            FutureBuilder<TvDetails>(
              future: _tvDetailsFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox.shrink();
                }

                final creator = getTvCreator(snapshot.data!.createdBy);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
                      child: Text(
                        "Director",
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                    SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        ' ${creator?.name ?? 'N/A'}',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                );
              },
            ),
            SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 14, right: 14),
              child: Divider(thickness: 0.3, color: Colors.grey),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Casting", style: TextStyle(color: Colors.white54)),
            ),
            SizedBox(height: 16),
            FutureBuilder<MovieCredits>(
              future: _creditsFuture,
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const SizedBox.shrink();

                final cast = snapshot.data!.cast.take(10).toList();

                return SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cast.length,
                    itemBuilder: (context, index) {
                      final actor = cast[index];

                      return Container(
                        width: 80, // 👈 controls spacing consistency
                        margin: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ), // 👈 GAP
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundImage: actor.profilePath.isNotEmpty
                                  ? NetworkImage(
                                      'https://image.tmdb.org/t/p/w185${actor.profilePath}',
                                    )
                                  : null,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              actor.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
