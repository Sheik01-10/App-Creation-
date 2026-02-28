import 'package:flutter/material.dart';
import '../widgets/step_card.dart';

class MobileConnectScreen extends StatefulWidget {
  @override
  State<MobileConnectScreen> createState() => _MobileConnectScreenState();
}

class _MobileConnectScreenState extends State<MobileConnectScreen>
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // TITLE
                animatedItem(
                  1,
                  const Text(
                    "Mobile Connect",
                    style: TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                animatedItem(
                  2,
                  const Text(
                    "Run your Flutter app on a real Android device\nstep by step using your own videos",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // STEP 1
                animatedItem(
                  3,
                  StepCard(
                    step: 1,
                    title: "Enable Developer Options",
                    desc:
                        "Open Settings on your Android phone.\n"
                        "Go to About Phone.\n"
                        "Tap Build Number 7 times.\n"
                        "Developer Options will be enabled.",
                    videoPath:
                        "assets/videos/mobile_connect/mobile_step1.mp4",
                  ),
                ),

                // STEP 2
                animatedItem(
                  4,
                  StepCard(
                    step: 2,
                    title: "Enable USB Debugging",
                    desc:
                        "Open Settings → Developer Options.\n"
                        "Turn ON USB Debugging.\n"
                        "Allow permissions if asked.",
                    videoPath:
                        "assets/videos/mobile_connect/mobile_step2.mp4",
                  ),
                ),

                // STEP 3
                animatedItem(
                  5,
                  StepCard(
                    step: 3,
                    title: "Connect Mobile to PC",
                    desc:
                        "Connect your phone to PC using USB cable.\n"
                        "Allow USB Debugging permission popup.\n"
                        "Select File Transfer mode.",
                    videoPath:
                        "assets/videos/mobile_connect/mobile_step3.mp4",
                  ),
                ),

                // STEP 4
                animatedItem(
                  6,
                  StepCard(
                    step: 4,
                    title: "Check Connected Devices",
                    desc:
                        "Open Command Prompt.\n"
                        "Run: flutter devices\n"
                        "Your mobile device should be listed.",
                    videoPath:
                        "assets/videos/mobile_connect/mobile_step3.mp4",
                  ),
                ),

                // STEP 5
                animatedItem(
                  7,
                  StepCard(
                    step: 5,
                    title: "Run App on Mobile",
                    desc:
                        "Run this command:\n\n"
                        "flutter run\n\n"
                        "Your app will launch on the connected phone.",
                    videoPath:
                        "assets/videos/mobile_connect/mobile_step3.mp4",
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

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
