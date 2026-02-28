import 'package:flutter/material.dart';
import 'luxury_video_player.dart';
import 'package:url_launcher/url_launcher.dart';

class StepCard extends StatelessWidget {
  final int step;
  final String title;
  final String desc;

  // 🎯 Either one
  final String? videoPath;   // OWN VIDEO
  final String? youtubeUrl;  // YOUTUBE VIDEO

  const StepCard({
    super.key,
    required this.step,
    required this.title,
    required this.desc,
    this.videoPath,
    this.youtubeUrl,
  });

  Future<void> _openYoutube(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text("STEP $step",
              style: const TextStyle(color: Colors.white60)),

          const SizedBox(height: 6),

          Text(title,
              style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          Text(desc,
              style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.6)),

          const SizedBox(height: 16),

          // 🎬 VIDEO SECTION
          AspectRatio(
            aspectRatio: 16 / 9,
            child: _buildVideo(),
          ),
        ],
      ),
    );
  }

  Widget _buildVideo() {
    // ✅ OWN VIDEO
    if (videoPath != null) {
      return LuxuryVideoPlayer(videoPath: videoPath!);
    }

    // ✅ YOUTUBE VIDEO
    if (youtubeUrl != null) {
      return GestureDetector(
        onTap: () => _openYoutube(youtubeUrl!),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Icon(
              Icons.play_circle_fill,
              color: Colors.red,
              size: 70,
            ),
          ),
        ),
      );
    }

    return const SizedBox();
  }
}
