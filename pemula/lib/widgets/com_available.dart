import 'dart:convert';

import 'package:flutter/material.dart';

// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:pemula/pages/detail.dart';

class ComAvailable extends StatefulWidget {
  const ComAvailable({super.key});

  @override
  State<ComAvailable> createState() => _ComAvailableState();
}

class _ComAvailableState extends State<ComAvailable> {
  List tv = [];

  @override
  void initState() {
    super.initState();
    fetchTv();
  }

  Future<void> fetchTv() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/tv/popular?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US&page=1',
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
    return Column(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20.0, right: 130),
          child: Text(
            'Available Now: Season 1',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 250,
          child:
              tv.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: tv.length,
                    itemBuilder: (context, index) {
                      final tV = tv[index];
                      final backDrop = tV['backdrop_path'];
                      if (backDrop == null) return SizedBox();
                      final posterUrl =
                          'https://image.tmdb.org/t/p/w500$backDrop';

                      final title = tV['original_name'];
                      final description = tV['overview'];
                      final rating = tV['vote_average'].toString();
                      final releaseDate = tV['first_air_date'];
                      final popularity = tV['popularity'].toString();
                      final character = tV['character'] ?? '-';
                      final episode = tV['episode_count']?.toString() ?? '0';
                      final tvId = tV['id'].toString();

                      return GestureDetector(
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
                        child: SizedBox(
                          child: Column(
                            children: <Widget>[
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: SizedBox(
                                  width: 360,
                                  height: 200,
                                  child: Image.network(
                                    posterUrl,
                                    fit: BoxFit.cover,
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
        Padding(
          padding: const EdgeInsets.only(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: null,
                    icon: Icon(Icons.play_arrow, color: Colors.white),
                  ),
                  Text('Play', style: TextStyle(color: Colors.white)),
                ],
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: null,
                    icon: Icon(Icons.add, color: Colors.white),
                  ),
                  Text('My List', style: TextStyle(color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
