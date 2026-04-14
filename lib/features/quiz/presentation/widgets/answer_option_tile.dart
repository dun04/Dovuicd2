import 'package:flutter/material.dart';

class AnswerOptionTile extends StatelessWidget {
  const AnswerOptionTile({
    super.key,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.hasAnswered,
    required this.onTap,
  });

  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool hasAnswered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    Color borderColor = colorScheme.outlineVariant;
    Color? backgroundColor;

    if (hasAnswered && isCorrect) {
      borderColor = Colors.green;
      backgroundColor = Colors.green.withAlpha(25);
    } else if (hasAnswered && isSelected && !isCorrect) {
      borderColor = Colors.red;
      backgroundColor = Colors.red.withAlpha(20);
    } else if (isSelected) {
      borderColor = colorScheme.primary;
      backgroundColor = colorScheme.primaryContainer.withAlpha(90);
    }

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: hasAnswered ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
          color: backgroundColor,
        ),
        child: Text(text, style: Theme.of(context).textTheme.bodyLarge),
      ),
    );
  }
}
