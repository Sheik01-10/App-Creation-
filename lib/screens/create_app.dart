import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/luxury_video_player.dart';

class CreateAppScreen extends StatefulWidget {
  @override
  State<CreateAppScreen> createState() => _CreateAppScreenState();
}

class _CreateAppScreenState extends State<CreateAppScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> openYoutube(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Widget animatedItem(int index, Widget child) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: _controller,
        curve: Interval(0.1 * index, 1, curve: Curves.easeInOut),
      ),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.2),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Interval(0.1 * index, 1, curve: Curves.easeOutCubic),
          ),
        ),
        child: child,
      ),
    );
  }

  // 🔥 HYBRID STEP CARD
  Widget stepCard({
    required int step,
    required String title,
    required String desc,
    String? youtubeUrl,
    String? videoPath,
  }) {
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

          const SizedBox(height: 12),

          Text(desc,
              style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.6)),

          const SizedBox(height: 18),

          AspectRatio(
            aspectRatio: 16 / 9,
            child: _buildVideo(youtubeUrl, videoPath),
          ),
        ],
      ),
    );
  }

  Widget _buildVideo(String? youtubeUrl, String? videoPath) {
    // ✅ OWN VIDEO
    if (videoPath != null && videoPath.isNotEmpty) {
      return LuxuryVideoPlayer(videoPath: videoPath);
    }

    // ✅ YOUTUBE VIDEO
    if (youtubeUrl != null && youtubeUrl.isNotEmpty) {
      return GestureDetector(
        onTap: () => openYoutube(youtubeUrl),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF141E30),
              Color(0xFF243B55),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                animatedItem(
                  1,
                  const Text(
                    "Create Flutter App",
                    style: TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                animatedItem(
                  2,
                  const Text(
                    "Learn how to create your first Flutter app\nstep by step with videos",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // STEP 1 – YOUTUBE
                animatedItem(
                  3,
                  stepCard(
                    step: 1,
                    title: "Open Command Prompt",
                    desc:
                        "Press Windows + R\n"
                        "Type cmd and press Enter\n"
                        "Command Prompt will open.",
                    youtubeUrl:
                        "https://www.youtube.com/watch?v=bgSSJQolR0E",
                  ),
                ),

                // STEP 2 – OWN VIDEO
                animatedItem(
                  4,
                  stepCard(
                    step: 2,
                    title: "Create Flutter Project",
                    desc:
                        "Run this command:\n\n"
                        "flutter create my_app",
                    videoPath:
                        "assets/videos/create_app/create_step2.mp4",
                  ),
                ),

                // STEP 3 – OWN VIDEO
                animatedItem(
                  5,
                  stepCard(
                    step: 3,
                    title: "Run Flutter App",
                    desc:
                        "Run this command:\n\n"
                        "flutter run",
                    videoPath:
                        "assets/videos/create_app/create_step2.mp4",
                  ),
                ),

                // STEP 4 – YOUTUBE
                animatedItem(
                  6,
                  stepCard(
                    step: 4,
                    title: "Hot Reload & Edit Code",
                    desc:
                        "Edit lib/main.dart\n"
                        "Save file\n"
                        "Hot Reload will update UI instantly",
                    videoPath:
                        "assets/videos/create_app/create_step3.mp4",
                  ),
                ),

                const SizedBox(height: 40),

                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Back to Home",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
