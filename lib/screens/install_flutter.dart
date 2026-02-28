import 'package:flutter/material.dart';
import '../widgets/step_card.dart';

class InstallFlutterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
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
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // TITLE
                Text(
                  "Install Flutter",
                  style: TextStyle(
                    fontSize: 36,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Step by step Flutter installation\nusing your own videos",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),

                SizedBox(height: 40),

                // STEP 1
                StepCard(
                  step: 1,
                  title: "Download Flutter SDK",
                  desc:
                      "Open flutter.dev website.\n"
                      "Click Get Started → Download Flutter.\n"
                      "Choose Windows ZIP file.",
                  videoPath:
                      "assets/videos/install_flutter/install_step1.mp4",
                ),

                // STEP 2
                StepCard(
                  step: 2,
                  title: "Extract Flutter SDK",
                  desc:
                      "Extract the ZIP file.\n"
                      "Move flutter folder to C drive.\n"
                      "Path should be C:/flutter",
                  videoPath:
                      "assets/videos/install_flutter/install_step1.mp4",
                ),


                // STEP 3
                StepCard(
                  step: 3,
                  title: "Install Android Studio",
                  desc:
                      "Install Android Studio.\n"
                      "Install Android SDK & Emulator.\n"
                      "Accept licenses.",
                  videoPath:
                      "assets/videos/install_flutter/install_step3.mp4",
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

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
