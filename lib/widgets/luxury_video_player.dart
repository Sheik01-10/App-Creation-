import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../screens/fullscreen_video.dart';

class LuxuryVideoPlayer extends StatefulWidget {
  final String videoPath;

  const LuxuryVideoPlayer({super.key, required this.videoPath});

  @override
  State<LuxuryVideoPlayer> createState() => _LuxuryVideoPlayerState();
}

class _LuxuryVideoPlayerState extends State<LuxuryVideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        if (mounted) setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void togglePlayPause() {
    setState(() {
      _controller.value.isPlaying
          ? _controller.pause()
          : _controller.play();
    });
  }

  void seekForward() {
    _controller.seekTo(
      _controller.value.position + const Duration(seconds: 10),
    );
  }

  void seekBackward() {
    final pos =
        _controller.value.position - const Duration(seconds: 10);
    _controller.seekTo(pos < Duration.zero ? Duration.zero : pos);
  }

  @override
  Widget build(BuildContext context) {
    if (!_controller.value.isInitialized) {
      return Container(
        height: 250,
        width: double.infinity,
        color: Colors.black,
        child: const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    return GestureDetector(
      onTap: togglePlayPause,
      onDoubleTapDown: (details) {
        final width = MediaQuery.of(context).size.width;
        if (details.localPosition.dx < width / 2) {
          seekBackward();
        } else {
          seekForward();
        }
      },
      child: Container(
        height: 250,
        width: double.infinity,
        color: Colors.black,
        child: Stack(
          alignment: Alignment.center,
          children: [

            // 🎬 NORMAL BOX VIDEO (NO CROP)
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.contain, // 🔥 IMPORTANT FIX
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
            ),

            // ▶ PLAY / PAUSE ICON
            Icon(
              _controller.value.isPlaying
                  ? Icons.pause_circle_filled
                  : Icons.play_circle_fill,
              size: 64,
              color: Colors.white,
            ),

            // 🔲 FULLSCREEN BUTTON
            Positioned(
              bottom: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(
                  Icons.fullscreen,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FullScreenVideo(
                        videoPath: widget.videoPath,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
