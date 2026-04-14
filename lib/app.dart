import 'package:flutter/material.dart';

import 'features/quiz/data/local_quiz_repository.dart';
import 'features/quiz/presentation/controllers/quiz_controller.dart';
import 'features/quiz/presentation/screens/home_screen.dart';

class QuizApp extends StatelessWidget {
  QuizApp({super.key})
    : controller = QuizController(repository: const LocalQuizRepository()) {
    controller.loadCategories();
  }

  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đố vui dân gian',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: HomeScreen(controller: controller),
    );
  }
}
