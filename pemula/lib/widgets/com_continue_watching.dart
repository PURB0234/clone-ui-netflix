import 'package:flutter/material.dart';

class ComContinueWatching extends StatelessWidget {
  const ComContinueWatching({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.0,
      child: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: 20.0, right: 100.0),
            child: Text(
              'Continue Watching for Hidup capcut',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: SizedBox(
                    width: 100.0,
                    child: Column(
                      children: <Widget>[
                        SizedBox(
                          height: 180.0,
                          width: 150.0,
                          child: Image.asset('assets/images/poster2.png'),
                        ),
                        LinearProgressIndicator(value: 50.0),
                        Row(
                          children: <Widget>[
                            IconButton(
                              onPressed: null,
                              icon: Icon(
                                Icons.info_outline,
                                color: Colors.white,
                              ),
                            ),
                            IconButton(
                              onPressed: null,
                              icon: Icon(Icons.more_vert, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
