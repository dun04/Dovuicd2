import 'package:flutter/material.dart';

import '../controllers/quiz_controller.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.controller});

  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    final total = controller.questions.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Kết quả')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.celebration_rounded,
                  size: 72,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  'Bạn đã hoàn thành màn chơi!',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text('Điểm của bạn: ${controller.score}/$total'),
                        const SizedBox(height: 8),
                        Text('Điểm cao nhất: ${controller.highScore}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: () {
                    final ok = controller.restartCurrentCategoryQuiz();
                    if (!ok) {
                      return;
                    }
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => QuizScreen(controller: controller),
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Chơi lại'),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Quay về trang chủ'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
