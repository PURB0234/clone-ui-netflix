import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:pemula/pages/detail.dart';

class ComMoviesTv extends StatefulWidget {
  const ComMoviesTv({super.key});

  @override
  State<ComMoviesTv> createState() => _ComMoviesTvState();
}

class _ComMoviesTvState extends State<ComMoviesTv> {
  List movies = [];

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/trending/all/day?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US',
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        movies = jsonData['results'];
      });
    } else {
      // ignore: avoid_print
      print('Gagal fetch data dari TMDB');
    }
  }

  @override
  Widget build(BuildContext context) {
    return movies.isEmpty
        ? const Center(child: CircularProgressIndicator(color: Colors.red))
        : GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 100 / 150,
          ),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            final posterUrl =
                'https://image.tmdb.org/t/p/w500${movie['poster_path']}';

            final title = movie['title'];
            final description = movie['overview'];
            final rating = movie['vote_average'].toString();
            final releaseDate = movie['release_date'];
            final popularity = movie['popularity'].toString();
            final character = movie['character'] ?? '-';
            final episode = movie['episode_count']?.toString() ?? '0';
            final movieId = movie['id'].toString();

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
                            movieId: movieId,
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
