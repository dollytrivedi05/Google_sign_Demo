import 'package:flutter/material.dart';
import 'package:google_signin_demo/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Google Signin Demo',
      theme: ThemeData(primaryColor: Colors.deepPurple),
      home: const SplashScreen(),
    );
  }
}
