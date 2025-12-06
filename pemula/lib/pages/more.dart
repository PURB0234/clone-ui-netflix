import 'package:flutter/material.dart';
import 'package:pemula/widgets/more/wid_link_netflix.dart';
import 'package:pemula/widgets/more/wid_theme.dart';

class More extends StatelessWidget {
  const More({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            WidTheme(),
            WidLinkNetflix()
          ]
        ),
      ),
    );
  }
}
