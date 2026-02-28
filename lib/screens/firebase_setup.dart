import 'package:app_created/widgets/step_card.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class FirebaseSetupScreen extends StatefulWidget {
  @override
  State<FirebaseSetupScreen> createState() => _FirebaseSetupScreenState();
}

class _FirebaseSetupScreenState extends State<FirebaseSetupScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> openVideo(String url) async {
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
          begin: Offset(0, 0.2),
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

  Widget stepCard({
    required int step,
    required String title,
    required String desc,
    required String videoUrl,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 28),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "STEP $step",
            style: TextStyle(
              color: Colors.white60,
              letterSpacing: 1.3,
            ),
          ),
          SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            desc,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.6,
            ),
          ),
          SizedBox(height: 18),
          GestureDetector(
            onTap: () => openVideo(videoUrl),
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: LinearGradient(
                  colors: [Colors.black54, Colors.black87],
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.play_circle_fill,
                  size: 72,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            "▶ Tap to watch video",
            style: TextStyle(color: Colors.white54),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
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
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                animatedItem(
                  1,
                  Text(
                    "Firebase Integration",
                    style: TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 10),

                animatedItem(
                  2,
                  Text(
                    "Learn how to connect Firebase with Flutter\nstep by step (very easy)",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ),

                SizedBox(height: 40),

                animatedItem(
                  3,
                  stepCard(
                    step: 1,
                    title: "What is Firebase?",
                    desc:
                        "Firebase is a backend service by Google.\n\n"
                        "It provides:\n"
                        "• Login / Authentication\n"
                        "• Database\n"
                        "• Storage\n"
                        "• Notifications\n\n"
                        "No server coding needed.",
                    videoUrl:
                        "https://www.youtube.com/watch?v=O17OWyx08Cg",
                  ),
                ),
                animatedItem(
                  4,
                  StepCard(
                    step: 2,
                    title: "Create Firebase Project",
                    desc:
                        "Go to console.firebase.google.com\n"
                        "Click Add Project\n"
                        "Give project name\n"
                        "Click Continue",
                    videoPath:
                        "assets/videos/firebase_setup/firebase_step1.mp4",
                  ),
                ),

                animatedItem(
                  5,
                  stepCard(
                    step: 3,
                    title: "Add Flutter App to Firebase",
                    desc:
                        "Inside Firebase project\n"
                        "Click Android icon\n"
                        "Enter package name\n"
                        "Register app",
                    videoUrl:
                        "https://www.youtube.com/watch?v=fxD2D8D5wzA",
                  ),
                ),

                animatedItem(
                  6,
                  stepCard(
                    step: 4,
                    title: "Download google-services.json",
                    desc:
                        "Download google-services.json file\n"
                        "Paste it inside:\n"
                        "android/app/ folder",
                    videoUrl:
                        "https://www.youtube.com/watch?v=8sKZp7vYv7A",
                  ),
                ),

                animatedItem(
                  7,
                  stepCard(
                    step: 5,
                    title: "Add Firebase Packages",
                    desc:
                        "Add these packages in pubspec.yaml:\n\n"
                        "firebase_core\n"
                        "firebase_auth\n"
                        "cloud_firestore",
                    videoUrl:
                        "https://www.youtube.com/watch?v=Eo3E0Z5jR5U",
                  ),
                ),

                animatedItem(
                  8,
                  stepCard(
                    step: 6,
                    title: "Initialize Firebase",
                    desc:
                        "In main.dart:\n\n"
                        "WidgetsFlutterBinding.ensureInitialized();\n"
                        "await Firebase.initializeApp();\n\n"
                        "This connects app to Firebase.",
                    videoUrl:
                        "https://www.youtube.com/watch?v=2gq0RjXrV7U",
                  ),
                ),

                SizedBox(height: 40),

                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "Back to Home",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),

                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
