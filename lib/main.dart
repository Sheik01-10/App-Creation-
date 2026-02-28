import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(FlutterLearningApp());
}

class FlutterLearningApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Learning App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}
