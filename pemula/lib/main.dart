import 'package:flutter/material.dart';
import 'package:pemula/pages/comingsoon.dart';
import 'package:pemula/pages/download.dart';
import 'package:pemula/pages/home_netflix.dart';
import 'package:pemula/pages/more.dart';
import 'package:pemula/pages/searching.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // const _MyAppState({super.key});

  int _currentIndex = 0;

  final List<Widget> _children = [
    // ignore: avoid_unnecessary_containers
    Container(child: HomeNetflix()),
    // ignore: avoid_unnecessary_containers
    Container(child: Searching()),
    // ignore: avoid_unnecessary_containers
    Container(child: Comingsoon()),
    // ignore: avoid_unnecessary_containers
    Container(child: Download()),
    // ignore: avoid_unnecessary_containers
    Container(child: More()),
  ];

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: const Login(),
      home: Scaffold(
        body: _children[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey.shade500,
          selectedFontSize: 14.0,
          selectedIconTheme: IconThemeData(color: Colors.white),
          unselectedFontSize: 12.0,
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_sharp),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.video_library_outlined),
              label: 'Coming soon',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.file_download_outlined),
              label: 'Download',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'More'),
          ],
        ),
      ),
    );
  }
}
