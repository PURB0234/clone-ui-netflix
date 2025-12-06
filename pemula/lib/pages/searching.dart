import 'package:flutter/material.dart';
import 'package:pemula/widgets/com_movies_tv.dart';

class Searching extends StatelessWidget {
  const Searching({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Icon(Icons.search, color: Colors.grey),
        // ignore: avoid_unnecessary_containers
        title: Container(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search a show, movie, genre, etc.',
              hintStyle: TextStyle(color: Colors.white),
              suffixIcon: IconButton(
                onPressed: null,
                icon: Icon(Icons.keyboard_voice, color: Colors.grey,),
              ),
              border: InputBorder.none
            ),
          ),
        ),
      ),
      // ignore: avoid_unnecessary_containers
      body: Container(
        child: Column(
          children: <Widget>[
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    'Most frequntly searched',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17.0
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
                child: ComMoviesTv(),
            )
          ],
        ),
      ),
    );
  }
}
