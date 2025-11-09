import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/exam_list_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Распоред за испити - [223040]",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 138, 234, 119)),
      ),
      home: const ExamListScreen(title: "Распоред за испити - [223040]"),
    );
  }
}