import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:pemula/pages/person_detail.dart';

class WidTrendingPeople extends StatefulWidget {
  const WidTrendingPeople({super.key});

  @override
  State<WidTrendingPeople> createState() => _WidTrendingPeopleState();
}

class _WidTrendingPeopleState extends State<WidTrendingPeople> {
  List people = [];

  @override
  void initState() {
    super.initState();
    fetchTrendingPeople();
  }

  Future<void> fetchTrendingPeople() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/trending/person/day?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US',
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        people = jsonData['results'];
      });
    } else {
      // ignore: avoid_print
      print('Gagal fetch data dari TMDB');
    }
  }

  @override
  Widget build(BuildContext context) {
    return people.isEmpty
        ? const Center(child: CircularProgressIndicator(color: Colors.red))
        : GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 100 / 150,
          ),
          itemCount: people.length,
          itemBuilder: (context, index) {
            final person = people[index];
            final name = person['name'] ?? '-';
            final profilePath = person['profile_path'];
            // ignore: unused_local_variable
            final knownFor = person['known_for'];

            final imageUrl =
                profilePath != null
                    ? 'https://image.tmdb.org/t/p/w500$profilePath'
                    : 'https://via.placeholder.com/100x150?text=No+Image';

            return Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => PersonDetail(personId: person['id']),
                        ),
                      );
                    },
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      placeholder:
                          (context, url) => const SizedBox(
                            height: 120,
                            width: 90,
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ),
                      errorWidget:
                          (context, url, error) => const Icon(Icons.error),
                      fit: BoxFit.cover,
                      height: 120,
                      width: 90,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  name,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            );
          },
        );
  }
}
