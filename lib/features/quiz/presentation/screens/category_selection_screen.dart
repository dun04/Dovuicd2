import 'package:flutter/material.dart';

import '../../domain/models/quiz_category.dart';
import '../controllers/quiz_controller.dart';
import 'quiz_screen.dart';

class CategorySelectionScreen extends StatelessWidget {
  const CategorySelectionScreen({super.key, required this.controller});

  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Chọn lĩnh vực câu đố')),
          backgroundColor: const Color(0xFF2E2D78),
          body: ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: controller.categories.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              return _CategoryCard(
                category: category,
                onTap: () {
                  final ok = controller.startQuizForCategory(category);
                  if (!ok) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Lĩnh vực này đang được cập nhật câu hỏi.',
                        ),
                      ),
                    );
                    return;
                  }

                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => QuizScreen(controller: controller),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.category, required this.onTap});

  final QuizCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F1F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  category.thumbnail,
                  style: const TextStyle(fontSize: 30),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E5EB),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Text(
                        'IQ/ĐỐ VUI',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF54545F),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E2A89),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${category.questionCount} câu hỏi - ${category.playCount} lượt chơi',
                      style: const TextStyle(
                        fontSize: 15,
                        color: Color(0xFF54545F),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
