import 'package:flutter/material.dart';
import 'flutter_intro.dart';
import 'install_flutter.dart';
import 'create_app.dart';
import 'mobile_connect.dart';
import 'basic_code.dart';
import 'firebase_setup.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  // 🔥 FIXED NAME (change here)
  final String userName = "Sheik";

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 2));
    _controller.forward();

    // 🔥 SHOW WELCOME POPUP AFTER HOME LOAD
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showWelcomePopup(context);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🔥 GRAND WELCOME POPUP
  void showWelcomePopup(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(26),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0F2027),
                  Color(0xFF203A43),
                  Color(0xFF2C5364),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 25,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Icon(
                  Icons.auto_awesome,
                  color: Colors.amber,
                  size: 70,
                ),

                SizedBox(height: 18),

                Text(
                  "Welcome 👋",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  userName,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 14),

                Text(
                  "Let’s start your Flutter journey 🚀",
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 26),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(
                        horizontal: 44, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Get Started",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 🔥 ANIMATION WRAPPER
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

  // 🔥 FEATURE CARD
  Widget featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget screen,
    required int index,
  }) {
    return animatedItem(
      index,
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => screen),
          );
        },
        child: Container(
          margin: EdgeInsets.only(bottom: 22),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Colors.white.withOpacity(0.12)),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.15),
                ),
                child: Icon(icon, color: Colors.white, size: 26),
              ),
              SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios,
                  color: Colors.white54, size: 18),
            ],
          ),
        ),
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

                animatedItem(
                  1,
                  Text(
                    "Flutter Learning",
                    style: TextStyle(
                      fontSize: 36,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 8),

                animatedItem(
                  2,
                  Text(
                    "From zero to app developer\nstep by step",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ),

                SizedBox(height: 40),

                featureCard(
                  index: 3,
                  icon: Icons.flash_on,
                  title: "Flutter Intro",
                  subtitle: "What is Flutter & why use it",
                  screen: FlutterIntroScreen(),
                ),

                featureCard(
                  index: 4,
                  icon: Icons.download,
                  title: "Install Flutter",
                  subtitle: "Complete installation with videos",
                  screen: InstallFlutterScreen(),
                ),

                featureCard(
                  index: 5,
                  icon: Icons.create,
                  title: "Create App",
                  subtitle: "Create your first Flutter app",
                  screen: CreateAppScreen(),
                ),

                featureCard(
                  index: 6,
                  icon: Icons.usb,
                  title: "Mobile Connect",
                  subtitle: "Run app on real Android device",
                  screen: MobileConnectScreen(),
                ),

                featureCard(
                  index: 7,
                  icon: Icons.code,
                  title: "Basic Code",
                  subtitle: "Understand Flutter code line by line",
                  screen: BasicCodeScreen(),
                ),

                featureCard(
                  index: 8,
                  icon: Icons.cloud,
                  title: "Firebase Setup",
                  subtitle: "Connect Firebase step by step",
                  screen: FirebaseSetupScreen(),
                ),

                SizedBox(height: 40),

                animatedItem(
                  9,
                  Center(
                    child: Text(
                      "🚀 Start building apps today",
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
