import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/movie_model.dart';
import 'package:movie_app/data/services/movie_api_service.dart';
import 'package:movie_app/pages/home_page_section.dart/section_1.dart';
import 'package:movie_app/pages/home_page_section.dart/section_2.dart';
import 'package:movie_app/pages/home_page_section.dart/section_3.dart';
import 'package:movie_app/pages/home_page_section.dart/section_4.dart';
import 'package:movie_app/widgets/appbar_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MovieApiService api = MovieApiService();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: customAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(5),
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // -------- Popular Movies --------
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Popular - Movies',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),

                FutureBuilder<List<Movie>>(
                  future: api.getPopularMovies(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox(
                        height: 145,
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      );
                    }
                    if (snapshot.hasError) {
                      return Text(
                        snapshot.error.toString(),
                        style: TextStyle(color: Colors.white),
                      );
                    }
                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Failed to load popular movies',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      );
                    }

                    return SectionOne(movies: snapshot.data!);
                  },
                ),

                // -------- Popular Series --------
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Popular - Series',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                FutureBuilder<List<Movie>>(
                  future: api.getPopularSeries(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox(
                        height: 145,
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      );
                    }

                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Failed to load popular movies',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      );
                    }

                    return SectionTwo(movies: snapshot.data!);
                  },
                ),

                // -------- Featured Movies --------
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Featured - Movies',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                FutureBuilder<List<Movie>>(
                  future: api.getFeaturedMovies(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox(
                        height: 145,
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      );
                    }

                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Failed to load featured movies',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      );
                    }

                    return SectionThree(movies: snapshot.data!);
                  },
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Featured - Movies',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                FutureBuilder<List<Movie>>(
                  future: api.getFeaturedSeries(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox(
                        height: 145,
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      );
                    }

                    if (snapshot.hasError || !snapshot.hasData) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Failed to load featured movies',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      );
                    }

                    return SectionFour(movies: snapshot.data!);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
