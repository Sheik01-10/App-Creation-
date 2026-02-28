import 'package:flutter/material.dart';

class BasicCodeScreen extends StatefulWidget {
  @override
  State<BasicCodeScreen> createState() => _BasicCodeScreenState();
}

class _BasicCodeScreenState extends State<BasicCodeScreen>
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

  Widget codeBlock(String code) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        code,
        style: TextStyle(
          fontFamily: 'monospace',
          color: Colors.greenAccent,
          fontSize: 14,
          height: 1.4,
        ),
      ),
    );
  }

  Widget explainCard(String title, String desc) {
    return Container(
      margin: EdgeInsets.only(bottom: 24),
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
            title,
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text(
            desc,
            style: TextStyle(
              fontSize: 15,
              color: Colors.white70,
              height: 1.6,
            ),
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
                    "Basic Flutter Code",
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
                    "Understand how Flutter code works\nline by line (very simple English)",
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
                  codeBlock(
                    "import 'package:flutter/material.dart';\n\n"
                    "void main() {\n"
                    "  runApp(MyApp());\n"
                    "}\n\n"
                    "class MyApp extends StatelessWidget {\n"
                    "  @override\n"
                    "  Widget build(BuildContext context) {\n"
                    "    return MaterialApp(\n"
                    "      home: Scaffold(\n"
                    "        appBar: AppBar(title: Text('Hello')),\n"
                    "        body: Center(child: Text('Hello Flutter')),\n"
                    "      ),\n"
                    "    );\n"
                    "  }\n"
                    "}",
                  ),
                ),

                animatedItem(
                  4,
                  explainCard(
                    "1️⃣ import 'package:flutter/material.dart';",
                    "This line imports Flutter's Material Design library.\n\n"
                    "Material Design gives us ready-made UI like buttons, app bar, text, icons.\n"
                    "Without this line, Flutter UI will not work.",
                  ),
                ),

                animatedItem(
                  5,
                  explainCard(
                    "2️⃣ void main()",
                    "This is the starting point of the app.\n\n"
                    "When you open the app, Flutter starts execution from here.",
                  ),
                ),

                animatedItem(
                  6,
                  explainCard(
                    "3️⃣ runApp(MyApp());",
                    "This tells Flutter:\n"
                    "👉 Run the app called MyApp.\n\n"
                    "MyApp is the root (top) widget of the app.",
                  ),
                ),

                animatedItem(
                  7,
                  explainCard(
                    "4️⃣ class MyApp extends StatelessWidget",
                    "This creates a widget (screen).\n\n"
                    "StatelessWidget means:\n"
                    "• Screen will not change automatically\n"
                    "• Used for simple UI",
                  ),
                ),

                animatedItem(
                  8,
                  explainCard(
                    "5️⃣ Widget build(BuildContext context)",
                    "This method builds the UI.\n\n"
                    "Flutter calls this method to draw everything on the screen.",
                  ),
                ),

                animatedItem(
                  9,
                  explainCard(
                    "6️⃣ MaterialApp",
                    "This is the main app wrapper.\n\n"
                    "It controls theme, routes, navigation and app structure.",
                  ),
                ),

                animatedItem(
                  10,
                  explainCard(
                    "7️⃣ Scaffold",
                    "Scaffold gives basic screen layout.\n\n"
                    "It provides:\n"
                    "• AppBar (top bar)\n"
                    "• Body (main content)\n"
                    "• Floating buttons",
                  ),
                ),

                animatedItem(
                  11,
                  explainCard(
                    "8️⃣ AppBar",
                    "AppBar is the top bar of the app.\n\n"
                    "It usually shows app title and actions.",
                  ),
                ),

                animatedItem(
                  12,
                  explainCard(
                    "9️⃣ Center & Text",
                    "Center widget places content in center of screen.\n\n"
                    "Text widget is used to display text on the screen.",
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
