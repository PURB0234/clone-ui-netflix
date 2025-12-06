import 'package:flutter/material.dart';
import 'package:pemula/pages/tv_shows.dart';
import 'package:pemula/widgets/com_available.dart';
// import 'package:pemula/widgets/com_continue_watching.dart';
import 'package:pemula/widgets/com_populer.dart';
import 'package:pemula/widgets/com_thumnail.dart';
import 'package:pemula/widgets/com_top_rated.dart';
import 'package:pemula/widgets/com_tv.dart';
import 'package:pemula/widgets/wid_trending.dart';

class HomeNetflix extends StatelessWidget {
  const HomeNetflix({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            backgroundColor: Colors.black,
            leading: Image.asset('assets/images/logo2.png', scale: 10.0),
            actions: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 5.0),
                child: MaterialButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TvShows()),
                    );
                  },
                  child: Text(
                    'TV Show',
                    style: TextStyle(color: Colors.white, fontSize: 18.0),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 5.0),
                child: MaterialButton(
                  onPressed: () {},
                  child: Text(
                    'Movies',
                    style: TextStyle(color: Colors.white, fontSize: 15.0),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: MaterialButton(
                  onPressed: () {},
                  child: Text(
                    'Category',
                    style: TextStyle(color: Colors.white, fontSize: 18.0),
                  ),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            // ignore: sized_box_for_whitespace
            child: ComThumnail(),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  MaterialButton(
                    onPressed: null,
                    child: Column(
                      children: <Widget>[
                        Icon(Icons.add, color: Colors.white),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            'My List',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: TextButton.icon(
                      onPressed: null,
                      label: Text(
                        'Play',
                        style: TextStyle(color: Colors.black),
                      ),
                      icon: Icon(
                        Icons.play_arrow,
                        size: 22.0,
                        color: Colors.black,
                      ),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.white,
                        // iconSi: 20,
                      ),
                    ),
                  ),
                  MaterialButton(
                    onPressed: null,
                    child: Column(
                      children: <Widget>[
                        Icon(Icons.info_outline, color: Colors.white),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            'Info',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // SliverToBoxAdapter(child: ComContinueWatching()),
          SliverToBoxAdapter(child: ComPopuler()),
          SliverToBoxAdapter(child: ComTopRated()),
          SliverToBoxAdapter(child: ComTv()),
          SliverToBoxAdapter(child: WidTrending()),
          SliverToBoxAdapter(child: ComAvailable()),
        ],
      ),
    );
  }
}
