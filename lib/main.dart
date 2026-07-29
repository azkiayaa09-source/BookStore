import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book Store',
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xffF8FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff4F46E5),
          primary: const Color(0xff4F46E5),
          secondary: const Color(0xff06B6D4),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}