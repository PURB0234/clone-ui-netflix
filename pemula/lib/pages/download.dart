import 'package:flutter/material.dart';

class Download extends StatelessWidget {
  const Download({super.key});

  @override
  Widget build(BuildContext context) {
    final condition = 'ON';
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black45,
        leading: IconButton(
          onPressed: null,
          icon: Icon(Icons.info_outline, color: Colors.white),
        ),
        title: Row(
          children: <Widget>[
            Text(
              'Smart Downloads',
              style: TextStyle(color: Colors.grey, fontSize: 17),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                condition,
                style: TextStyle(color: Colors.blueAccent, fontSize: 20),
              ),
            ),
          ],
        ),
      ),
      // ignore: avoid_unnecessary_containers
      body: Container(
        child: Center(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 150),
                child: Icon(
                  Icons.download_for_offline_rounded,
                  color: Colors.grey.shade600,
                  size: 250,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Column(
                  children: [
                    Text(
                      'Movies and TV shows that you',
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),
                    Text(
                      'download apper here.',
                      style: TextStyle(color: Colors.grey, fontSize: 20),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 80),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: MaterialButton(
                    onPressed: null,
                    child: Text(
                      'Find something to download',
                      style: TextStyle(color: Colors.black, fontSize: 15.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
