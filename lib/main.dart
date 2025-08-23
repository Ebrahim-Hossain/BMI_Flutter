import 'package:bmi_calculator/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color.fromARGB(255, 8, 13, 21),
        appBarTheme: AppBarTheme(
          backgroundColor: Color.fromARGB(255, 8, 13, 21),
        ),
      ),
      home: HomeScreen(),
    );
  }
}
