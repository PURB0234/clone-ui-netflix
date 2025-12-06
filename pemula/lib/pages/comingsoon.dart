import 'package:flutter/material.dart';
import 'package:pemula/widgets/wid_comingsoon.dart';

class Comingsoon extends StatelessWidget {
  const Comingsoon({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: WidComingsoon(),
      ),
    );
  }
}