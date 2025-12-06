import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:pemula/widgets/com_tv_shows.dart';

class TvShows extends StatefulWidget {
  const TvShows({super.key});

  @override
  State<TvShows> createState() => _TvShowsState();
}

class _TvShowsState extends State<TvShows> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Television', style: TextStyle(color: Colors.white),),
        leading: Icon(Icons.arrow_back, color: Colors.white,),
      ),
      body: SafeArea(

        child: Center(child: ComTvShows()),
      ),
      
    );
  }
}