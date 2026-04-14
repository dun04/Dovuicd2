import 'package:flutter/material.dart';

import '../controllers/quiz_controller.dart';
import '../widgets/answer_option_tile.dart';
import '../widgets/progress_header.dart';
import 'result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key, required this.controller});

  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final question = controller.currentQuestion;
        final title = controller.selectedCategory?.title ?? 'Câu hỏi đố vui';
        final hasAnswered = controller.selectedIndex != null;
        final isCorrectAnswer =
            controller.selectedIndex == question.correctIndex;

        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProgressHeader(
                    current: controller.currentIndex + 1,
                    total: controller.questions.length,
                    score: controller.score,
                    timeRemaining: controller.timeRemaining,
                    difficultyLabel: controller.difficultyLabel,
                  ),
                  const SizedBox(height: 18),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        question.text,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.separated(
                      itemCount: question.options.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        return AnswerOptionTile(
                          text: question.options[index],
                          isSelected: controller.selectedIndex == index,
                          isCorrect: question.correctIndex == index,
                          hasAnswered: controller.selectedIndex != null,
                          onTap: () => controller.chooseAnswer(index),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: hasAnswered && isCorrectAnswer
                        ? Container(
                            key: const ValueKey<String>('correct-message'),
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.withAlpha(18),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.green),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.celebration, color: Colors.green),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Chúc mừng! Bạn đã trả lời đúng.',
                                    style: TextStyle(color: Colors.green),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  ElevatedButton(
                    onPressed: controller.selectedIndex == null
                        ? null
                        : () {
                            final isFinished = controller.goToNextQuestion();
                            if (isFinished) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) =>
                                      ResultScreen(controller: controller),
                                ),
                              );
                            }
                          },
                    child: Text(
                      controller.isLastQuestion
                          ? 'Xem kết quả'
                          : 'Câu tiếp theo',
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
