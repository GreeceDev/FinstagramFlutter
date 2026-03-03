import 'package:finstagram/pages/HomePage.dart';
import 'package:finstagram/pages/SignUpPage.dart';
import 'package:finstagram/pages/LoginPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 209, 73, 10)),
      ),
      initialRoute: '/home',
      routes: {
        '/login': (context) => const Loginpage(),
        '/signup': (context) => const SignUpPage(),
        '/home': (context) => HomePage()
      },);
  }
}

