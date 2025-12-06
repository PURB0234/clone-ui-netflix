import 'dart:convert';

import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:pemula/widgets/video_play.dart';
// ignore: unused_import, depend_on_referenced_packages
import 'package:http/http.dart' as http;
// ignore: unused_import
// import 'package:flutter/services.dart';

class Detail extends StatefulWidget {
  const Detail({
    super.key,
    required this.posterPath,
    required this.title,
    required this.rating,
    required this.releaseDate,
    required this.popularity,
    required this.description,
    required this.character,
    required this.episode,
    required this.movieId,
    this.tvId,
  });

  final String posterPath;
  final String rating;
  final String title;
  final String releaseDate;
  final String popularity;
  final String description;
  final String? character;
  final String? episode;
  final String movieId;
  final String? tvId;

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  List<String> castName = [];
  Future<List<String>> fetchCast() async {
    final contentId = widget.tvId ?? widget.movieId;
    final type = widget.tvId != null ? "tv" : "movie";
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/$type/$contentId/credits?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5',
      ),
    );
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final castList = jsonData['cast'] as List;

      final characterNames =
          castList
              .take(5)
              .map<String>((actor) => actor['name'] as String)
              .toList();
      return characterNames;
    } else {
      // ignore: avoid_print
      print('Gagal fetch data dari TMDB');
      return [];
    }
  }

  @override
  void initState() {
    super.initState();
    fetchCast().then((names) {
      setState(() {
        castName = names;
      });
    });
  }

  Future<String?> fetchYoutubeKey() async {
    String? contentId = widget.tvId ?? widget.movieId;
    String type = widget.tvId != null ? "tv" : "movie";
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/$type/$contentId/videos?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5',
      ),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;

      final trailler = results.firstWhere(
        (video) => video['site'] == 'YouTube' && video['type'] == 'Trailer',
        orElse: () => null,
      );

      if (trailler != null) {
        return trailler['key'];
      }

      final teaser = results.firstWhere(
        (video) => video['site'] == 'YouTube' && video['type'] == 'Teaser',
        orElse: () => null,
      );

      if (teaser != null) {
        return teaser['key'];
      }

      final behindTheScenes = results.firstWhere(
        (video) =>
            video['site'] == 'YouTube' && video['type'] == 'Behind the Scenes',
        orElse: () => null,
      );

      if (behindTheScenes != null) {
        return behindTheScenes['key'];
      }

      final openingCredits = results.firstWhere(
        (video) =>
            video['site'] == 'YouTube' && video['type'] == 'Opening Credits',
        orElse: () => null,
      );

      if (openingCredits != null) {
        return openingCredits['key'];
      }

      final clip = results.firstWhere(
        (video) => video['site'] == 'YouTube' && video['type'] == 'Clip',
        orElse: () => null,
      );

      if (clip != null) {
        return clip['key'];
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  // ignore: sort_child_properties_last
                  child: Column(
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(top: 50.0),
                        child: SizedBox(
                          height: 250.0,
                          width: 150.0,
                          child: Image(image: NetworkImage(widget.posterPath)),
                        ),
                      ),
                      // if (widget.change != null)
                      Column(
                        children: [
                          Text(
                            widget.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20.0,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Container(
                                  color: Colors.grey,
                                  child: Text(
                                    // ignore: prefer_interpolation_to_compose_strings
                                    widget.rating + '+',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                                Text(
                                  widget.releaseDate,
                                  style: TextStyle(color: Colors.white),
                                ),
                                Text(
                                  widget.popularity,
                                  style: TextStyle(color: Colors.green),
                                ),
                                Text(
                                  '${widget.episode!} episode',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Container(
                              width: 350,
                              height: 35.0,
                              margin: EdgeInsets.only(right: 10, left: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: TextButton.icon(
                                onPressed: () async {
                                  final youtubeKey = await fetchYoutubeKey();

                                  if (youtubeKey != null) {
                                    final youtubeUrl =
                                        'https://www.youtube.com/watch?v=$youtubeKey';
                                    Navigator.push(
                                      // ignore: use_build_context_synchronously
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => VideoPlay(
                                              videoPath: youtubeUrl,
                                              isNetwork: true,
                                            ),
                                      ),
                                    );
                                  } else {
                                    // ignore: use_build_context_synchronously
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Trailer tidak tersedia'),
                                      ),
                                    );
                                  }
                                },
                                label: Text(
                                  'Play',
                                  style: TextStyle(color: Colors.black),
                                ),
                                icon: Icon(
                                  Icons.play_arrow,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Container(
                              width: 350,
                              height: 35.0,
                              margin: EdgeInsets.only(right: 10, left: 10),
                              decoration: BoxDecoration(
                                // ignore: deprecated_member_use
                                color: Colors.grey.shade500.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: TextButton.icon(
                                onPressed: null,
                                label: Text(
                                  'Download S1:E1',
                                  style: TextStyle(
                                    color: Colors.grey.shade400,
                                    fontSize: 15.0,
                                  ),
                                ),
                                icon: Icon(
                                  Icons.file_download_outlined,
                                  color: Colors.grey.shade400,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              top: 10,
                              right: 10,
                              left: 10,
                            ),
                            child: Text(
                              widget.description,
                              style: TextStyle(color: Colors.white),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 10, left: 10),
                            child: Column(
                              children: [
                                Text(
                                  // ignore: prefer_interpolation_to_compose_strings
                                  'Cast: ${castName.join(", ")}',
                                  style: TextStyle(color: Colors.grey),
                                  textAlign: TextAlign.start,
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                TextButton.icon(
                                  onPressed: null,
                                  label: Column(
                                    children: [
                                      Icon(Icons.add, color: Colors.white),
                                      Text(
                                        'My List',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: null,
                                  label: Column(
                                    children: [
                                      Icon(
                                        Icons.thumb_up_alt,
                                        color: Colors.white,
                                      ),
                                      Text(
                                        'Rate',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: null,
                                  label: Column(
                                    children: [
                                      Icon(Icons.share, color: Colors.white),
                                      Text(
                                        'Share',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: Colors.grey.shade600,
                            indent: 10,
                            endIndent: 10,
                          ),
                        ],
                      ),
                    ],
                  ),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(widget.posterPath),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black87,
                        BlendMode.darken,
                      ),
                    ),
                  ),
                ),
              ),
              expandedHeight: 755.0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
