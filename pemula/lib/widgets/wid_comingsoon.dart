import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:pemula/pages/detail.dart';

class WidComingsoon extends StatefulWidget {
  const WidComingsoon({super.key});

  @override
  State<WidComingsoon> createState() => _WidComingsoonState();
}

class _WidComingsoonState extends State<WidComingsoon> {
  List movies = [];
  Map<int, String> genreMap = {};

  Future<void> fetchGenre() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/genre/movie/list?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US&region=ID',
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
        'https://api.themoviedb.org/3/movie/upcoming?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US&region=ID&page=1',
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
        : ListView.builder(
          padding: const EdgeInsets.all(10),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            final backDrop = movie['backdrop_path'];
            if (backDrop == null) return SizedBox();
            final posterUrl = 'https://image.tmdb.org/t/p/w500$backDrop';

            final title = movie['title'];
            final description = movie['overview'];
            final rating = movie['vote_average'].toString();
            final releaseDate = movie['release_date'];
            final popularity = movie['popularity'].toString();
            final character = movie['character'] ?? '-';
            final episode = movie['episode_count']?.toString() ?? '0';
            final movieId = movie['id'].toString();
            final genreId = List<int>.from(movie['genre_ids'] ?? []);
            final genres = genreId.map((id) => genreMap[id] ?? '').toList();

            // ignore: avoid_unnecessary_containers
            return Container(
              child: Column(
                children: [
                  // ignore: avoid_unnecessary_containers
                  Container(
                    child: ClipRRect(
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
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10, bottom: 10),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(),
                                child: Image.network(
                                  posterUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(width: 150),
                        Column(
                          children: [
                            IconButton(
                              onPressed: null,
                              icon: Icon(
                                Icons.notifications,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Remind Me',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            IconButton(
                              onPressed: null,
                              icon: Icon(Icons.share, color: Colors.white),
                            ),
                            Text(
                              'Share',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(),
                    child: Row(
                      children: [
                        Text(
                          title,
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            description,
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 12,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            genres.join("  •  "),
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 50),
                ],
              ),
            );
          },
        );
  }
}
