import 'package:flutter/material.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({
    super.key,
    required this.current,
    required this.total,
    required this.score,
    required this.timeRemaining,
    required this.difficultyLabel,
  });

  final int current;
  final int total;
  final int score;
  final int timeRemaining;
  final String difficultyLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Câu $current/$total',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              'Điểm: $score',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Cấp độ: $difficultyLabel'),
            Text('Thời gian: ${timeRemaining}s'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: current / total),
      ],
    );
  }
}
