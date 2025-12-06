import 'package:flutter/material.dart';

class WidTheme extends StatefulWidget {
  const WidTheme({super.key});

  @override
  State<WidTheme> createState() => _WidThemeState();
}

class _WidThemeState extends State<WidTheme> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20),
                // ignore: sized_box_for_whitespace
                child: Container(
                  width: 60,
                  height: 80,
                  child: Image.asset(
                    'assets/images/netflix/theme1.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                // ignore: sized_box_for_whitespace
                child: Container(
                  width: 60,
                  height: 80,
                  child: Image.asset(
                    'assets/images/netflix/theme2.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                // ignore: sized_box_for_whitespace
                child: Container(
                  width: 60,
                  height: 80,
                  child: Image.asset(
                    'assets/images/netflix/theme3.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                // ignore: sized_box_for_whitespace
                child: Container(
                  width: 60,
                  height: 80,
                  child: Image.asset(
                    'assets/images/netflix/theme4.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(width: 1, color: Colors.grey),
                      bottom: BorderSide(width: 1, color: Colors.grey),
                      right: BorderSide(width: 1, color: Colors.grey),
                      left: BorderSide(width: 1, color: Colors.grey)
                    ),
                    borderRadius: BorderRadius.circular(5)
                  ),
                  child: IconButton(
                    onPressed: null,
                    icon: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Icon(Icons.edit, color: Colors.white, size: 15,),
                ),
                Padding(
                  padding: const EdgeInsets.only(),
                  child: Text(
                    'Manage Profile',
                    style: TextStyle(color: Colors.white),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
