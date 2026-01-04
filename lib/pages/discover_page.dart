import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/movie_model.dart';
import 'package:movie_app/data/services/movie_api_service.dart';
import 'package:movie_app/widgets/discover_fetched_tile.dart';
import 'package:movie_app/widgets/appbar_widget.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final MovieApiService api = MovieApiService();

  String selectedCategory = 'Movies';
  String selectedPopularity = 'Popular';
  String selectedGenre = 'All';

  final List<String> categories = ['Movies', 'TV Shows'];
  final List<String> popular = ['Popular', 'Top Rated', 'Upcoming'];
  final List<String> genre = ['All', 'Action', 'Drama', 'Comedy'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // 🔹 FILTER ROW
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildDropdown(
                  value: selectedCategory,
                  items: categories,
                  onChanged: (v) => setState(() => selectedCategory = v),
                ),
                _buildDropdown(
                  value: selectedPopularity,
                  items: popular,
                  onChanged: (v) => setState(() => selectedPopularity = v),
                ),
                _buildDropdown(
                  value: selectedGenre,
                  items: genre,
                  onChanged: (v) => setState(() => selectedGenre = v),
                ),
              ],
            ),
          ),

          // 🔹 CONTENT
          Expanded(
            child: FutureBuilder<List<Movie>>(
              future: api.getPopularMovies(), // later: pass filters
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                }

                if (snapshot.hasError || !snapshot.hasData) {
                  return const Center(
                    child: Text(
                      'Failed to load movies',
                      style: TextStyle(color: Colors.redAccent),
                    ),
                  );
                }

                return DiscoverFetchedTile(movies: snapshot.data!);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required Function(String) onChanged,
  }) {
    return DropdownButton<String>(
      value: value,
      dropdownColor: Colors.grey[900],
      icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
      style: const TextStyle(color: Colors.white, fontSize: 13),
      underline: Container(height: 1, color: Colors.black45),
      items: items
          .map(
            (item) => DropdownMenuItem(
              value: item,
              child: Text(item),
            ),
          )
          .toList(),
      onChanged: (v) => onChanged(v!),
    );
  }
}
