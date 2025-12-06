// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:pemula/models/video_item.dart';
// import 'package:pemula/pages/detail.dart';

// class ComAnimated extends StatelessWidget {
//   const ComAnimated({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: rootBundle.loadString('assets/data/animated.json'),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return CircularProgressIndicator();
//         } else if (snapshot.hasError) {
//           return Text("Error loading video data");
//         } else {
//           final List<dynamic> jsonData = json.decode(snapshot.data!);
//           final List<VideoItem> videos =
//               jsonData.map((e) => VideoItem.fromJson(e)).toList();
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 15.0,
//                   top: 15.0,
//                   bottom: 10.0,
//                 ),
//                 child: Text(
//                   'Animated',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18.0,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 180.0,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: videos.length,
//                   itemBuilder: (context, index) {
//                     final video = videos[index];
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 5.0),
//                       child: GestureDetector(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder:
//                                   (context) => Detail(
//                                     posterPath: video.poster,
//                                     year: video.year,
//                                     rating: video.rating,
//                                     season: video.season,
//                                     persentase: video.persentase,
//                                     description: video.description,
//                                     starring: video.starring,
//                                     title: video.title,
//                                   ),
//                             ),
//                           );
//                         },
//                         // padding: const EdgeInsets.symmetric(horizontal: 5.0),
//                         child: Column(
//                           children: [
//                             SizedBox(
//                               height: 140,
//                               width: 100,
//                               child: Image.asset(
//                                 video.poster,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                             SizedBox(height: 5),
//                             Text(
//                               video.title,
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 12,
//                               ),
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           );
//         }
//       },
//     );
//   }
// }
