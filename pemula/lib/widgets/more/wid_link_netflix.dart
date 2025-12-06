import 'package:flutter/material.dart';

class WidLinkNetflix extends StatefulWidget {
  const WidLinkNetflix({super.key});

  @override
  State<WidLinkNetflix> createState() => _WidLinkNetflixState();
}

class _WidLinkNetflixState extends State<WidLinkNetflix> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            width: 400,
            height: 247,
            margin: const EdgeInsets.only(top: 10),
            color: Color(0xFF1A1A1A),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 15),
                  child: Row(
                    children: [
                      Icon(Icons.chat_outlined, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        'Tell firends about Netflix',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10, left: 15),
                  child: Text(
                    'Lorem ipsum ucing garong anjai mabar hajarlah sikaaattttt welken ahh gasin abangkuh,',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10, left: 15),
                  child: Row(
                    children: [
                      Text(
                        'Terms & Conditions',
                        style: TextStyle(
                          color: Colors.white,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 10, left: 15, right: 15),
                  child: Row(
                    children: [
                      Container(
                        color: Colors.black,
                        width: 220,
                        height: 35,
                        child: TextField(
                          decoration: InputDecoration(border: InputBorder.none),
                        ),
                      ),
                      SizedBox(width: 10),
                      Padding(
                        padding: const EdgeInsets.only(),
                        child: Container(
                          width: 100,
                          height: 35,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.white,
                          ),
                          child: TextButton(
                            onPressed: null,
                            child: Text(
                              'Copy Link',
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 15, left: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(),
                        child: Container(
                          width: 45,
                          height: 45,
                          color: null,
                          child: Image.asset(
                            'assets/images/netflix/wa.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(width: 1, height: 45, color: Colors.grey),
                      Padding(
                        padding: const EdgeInsets.only(),
                        child: Container(
                          width: 45,
                          height: 45,
                          color: null,
                          child: Image.asset(
                            'assets/images/netflix/fb.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Container(width: 1, height: 45, color: Colors.grey),
                      Padding(
                        padding: const EdgeInsets.only(),
                        child: Container(
                          width: 45,
                          height: 45,
                          color: null,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/images/netflix/gmail.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Container(width: 1, height: 45, color: Colors.grey),
                      Padding(
                        padding: const EdgeInsets.only(),
                        child: MaterialButton(
                          onPressed: null,
                          child: Column(
                            children: [
                              Icon(Icons.more_horiz, color: Colors.white),
                              Text(
                                'More',
                                style: TextStyle(color: Colors.white),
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
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 10),
            child: Row(
              children: [
                Icon(Icons.check, color: Colors.white),
                Text('My List', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Divider(color: Colors.grey, indent: 1, endIndent: 1),
          Padding(
            padding: const EdgeInsets.only(),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton(
                      onPressed: null,
                      child: Text(
                        'App Settings',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    TextButton(
                      onPressed: null,
                      child: Text(
                        'Account',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    TextButton(
                      onPressed: null,
                      child: Text(
                        'Help',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    TextButton(
                      onPressed: null,
                      child: Text(
                        'Sign Out',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
