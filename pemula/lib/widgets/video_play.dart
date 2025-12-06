import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlay extends StatefulWidget {
  final String videoPath;
  final bool isNetwork;

  const VideoPlay({
    super.key,
    required this.videoPath,
    required this.isNetwork,
  });

  @override
  State<VideoPlay> createState() => _VideoPlayState();
}

class _VideoPlayState extends State<VideoPlay> {
  late YoutubePlayerController _youtubeController;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.videoPath);
    if (videoId != null) {
      _youtubeController = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
      );
    }
  }

  @override
  void dispose() {
    _youtubeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final videoId = YoutubePlayer.convertUrlToId(widget.videoPath);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(0, 227, 150, 150),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body:
            videoId == null
                ? const Center(
                  child: Text(
                    'Video ID tidak valid',
                    style: TextStyle(color: Colors.white),
                  ),
                )
                : YoutubePlayer(
                  controller: _youtubeController,
                  showVideoProgressIndicator: true,
                ),
      ),
    );
  }
}
