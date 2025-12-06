import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

class PersonDetail extends StatefulWidget {
  final int personId;

  const PersonDetail({super.key, required this.personId});

  @override
  State<PersonDetail> createState() => _PersonDetailState();
}

class _PersonDetailState extends State<PersonDetail> {
  Map<String, dynamic>? personData;

  @override
  void initState() {
    super.initState();
    fetchPersonDetails();
  }

  Future<void> fetchPersonDetails() async {
    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/person/${widget.personId}?api_key=f0db5746ca2a8a5f1037fd5b4a9b22f5&language=en-US',
      ),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      setState(() {
        personData = jsonData;
      });
    } else {
      // ignore: avoid_print
      print('Gagal mengambil detail orang');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (personData == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.red)),
      );
    }

    final profilePath = personData!['profile_path'];
    final imageUrl = profilePath != null
        ? 'https://image.tmdb.org/t/p/w500$profilePath'
        : 'https://via.placeholder.com/150x200?text=No+Image';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(personData!['name'] ?? '', style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(imageUrl, height: 250),
            ),
            const SizedBox(height: 20),
            Text(
              personData!['name'] ?? '',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Text(
              'Popularity: ${personData!['popularity']?.toStringAsFixed(1)}',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            if (personData!['place_of_birth'] != null)
              Text(
                'Born in: ${personData!['place_of_birth']}',
                style: TextStyle(color: Colors.white),
              ),
            if (personData!['birthday'] != null)
              Text(
                'Birthday: ${personData!['birthday']}',
                style: TextStyle(color: Colors.white),
              ),
            if (personData!['biography'] != null &&
                personData!['biography'].toString().trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  personData!['biography'],
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.justify,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
