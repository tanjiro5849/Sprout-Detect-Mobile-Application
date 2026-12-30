import 'package:flutter/material.dart';
import 'pages/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sprout Detect',
      theme: ThemeData(
        primaryColor: const Color(0xFF155D43),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Inter',
      ),
      home: const SplashScreen(),
    );
  }
}
