import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:pemula/pages/detail.dart';

class WidTrendingMovies extends StatefulWidget {
  const WidTrendingMovies({super.key});

  @override
  State<WidTrendingMovies> createState() => _WidTrendingMoviesState();
}

class _WidTrendingMoviesState extends State<WidTrendingMovies> {
  List tv = [];

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/trending/movie/day?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US',
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        tv = jsonData['results'];
      });
    } else {
      // ignore: avoid_print
      print('Gagal fetch data dari TMDB');
    }
  }

  @override
  Widget build(BuildContext context) {
    return tv.isEmpty
        ? const Center(child: CircularProgressIndicator(color: Colors.red))
        : GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 100 / 150,
          ),
          itemCount: tv.length,
          itemBuilder: (context, index) {
            final tV = tv[index];
            final posterUrl =
                'https://image.tmdb.org/t/p/w500${tV['poster_path']}';

            final title = tV['title'] ?? ['original_name'] ?? ['original_title'];
            final description = tV['overview'];
            final rating = tV['vote_average'].toString();
            final releaseDate = tV['release_date'];
            final popularity = tV['popularity'].toString();
            final character = tV['character'] ?? '-';
            final episode = tV['episode_count']?.toString() ?? '0';
            final tvId = tV['id'].toString();

            return ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => Detail(
                            posterPath: posterUrl,
                            title: title,
                            rating: rating,
                            releaseDate: releaseDate,
                            popularity: popularity,
                            description: description,
                            character: character,
                            episode: episode,
                            movieId: tvId,
                          ),
                    ),
                  );
                },
                child: Image.network(posterUrl, fit: BoxFit.cover),
              ),
            );
          },
        );
  }
}
