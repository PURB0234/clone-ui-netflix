import 'dart:convert';

import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:carousel_slider/carousel_slider.dart';

// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:pemula/pages/detail.dart';

class ComThumnail extends StatefulWidget {
  const ComThumnail({super.key});

  @override
  State<ComThumnail> createState() => _ComThumnailState();
}

class _ComThumnailState extends State<ComThumnail> {
  List movies = [];

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/movie/now_playing?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US&page=1',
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
    // ignore: sized_box_for_whitespace, avoid_unnecessary_containers
    return Container(
      child: Column(
        children: [
          if (movies.isEmpty)
            // ignore: sized_box_for_whitespace
            Container(
              height: 250,
              child: Center(
                child: CircularProgressIndicator(color: Colors.red),
              ),
            )
          else
            CarouselSlider(
              options: CarouselOptions(
                height: 250.0,
                viewportFraction: 0.5,
                enlargeCenterPage: true,
                autoPlay: true,
                autoPlayAnimationDuration: Duration(milliseconds: 200),
              ),
              items:
                  movies.map((movie) {
                    final posterPath = movie['poster_path'];
                    final imageUrl =
                        'https://image.tmdb.org/t/p/w500$posterPath';
                    final title = movie['title'];
                    final description = movie['overview'];
                    final rating = movie['vote_average'].toString();
                    final releaseDate = movie['release_date'];
                    final popularity = movie['popularity'].toString();
                    final character = movie['character'] ?? '-';
                    final episode = movie['episode_count']?.toString() ?? '0';
                    final movieId = movie['id'].toString();

                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          margin: EdgeInsets.symmetric(horizontal: 3.0),
                          child: ClipRRect(
                            // ignore: sort_child_properties_last
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => Detail(
                                          posterPath: imageUrl,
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
                              child: Image.network(imageUrl),
                            ),
                            borderRadius: BorderRadius.circular(0),
                          ),
                        );
                      },
                    );
                  }).toList(),
            ),
        ],
      ),
    );
  }
}
