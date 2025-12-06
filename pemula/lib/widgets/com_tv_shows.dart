import 'package:flutter/material.dart';

class ComTvShows extends StatefulWidget {
  const ComTvShows({super.key});

  @override
  State<ComTvShows> createState() => _ComTvShowsState();
}

class _ComTvShowsState extends State<ComTvShows> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Text('Naon welah', style: TextStyle(color: Colors.white),),
    );
  }
}