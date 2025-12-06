import 'dart:convert';

import 'package:flutter/material.dart';
// ignore: unnecessary_import
import 'package:flutter/services.dart';
// ignore: unused_import
import 'package:pemula/models/video_item.dart';
// ignore: unused_import
import 'package:pemula/pages/detail.dart';

// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

class ComPopuler extends StatefulWidget {
  const ComPopuler({super.key});

  @override
  State<ComPopuler> createState() => _ComPopulerState();
}

class _ComPopulerState extends State<ComPopuler> {
  List movies = [];
  Map<int, String> genreMap = {};

  Future<void> fetchGenre() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/genre/movie/list?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US',
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final genres = jsonData['genres'] as List;
      setState(() {
        genreMap = {for (var genre in genres) genre['id']: genre['name']};
      });
    } else {
      // ignore: avoid_print
      print('Gagal fetch data dari TMDB');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchGenre().then((_) {
      fetchMovies();
    });
  }

  Future<void> fetchMovies() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/movie/popular?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US&page=1',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15.0, top: 20.0, bottom: 10.0),
          child: Text(
            'Populer on Netflix',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 215.0,
          child:
              movies.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                    scrollDirection: Axis.horizontal,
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
                      final genreId = List<int>.from(movie['genre_ids'] ?? []);
                      final genres =
                          genreId.map((id) => genreMap[id] ?? '').toList();

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5.0),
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
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 5),
                                child: SizedBox(
                                  height: 150,
                                  width: 100,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(5),
                                    child: Image.network(
                                      posterUrl,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              SizedBox(
                                width: 100,
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              SizedBox(
                                width: 100,
                                child: Text(
                                  genres.join(", "),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              SizedBox(
                                width: 100,
                                // ignore: avoid_unnecessary_containers
                                child: Container(
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 3,
                                          left: 0,
                                        ),
                                        child: Icon(
                                          Icons.star,
                                          color: Colors.yellow,
                                          size: 15.5,
                                        ),
                                      ),
                                      Text(
                                        rating,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
        ),
      ],
    );
  }
}
