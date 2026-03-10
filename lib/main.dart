import 'package:flutter/material.dart';
import 'package:practice_app/First_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: First_screen(),debugShowCheckedModeBanner: false,
    );
  }
}