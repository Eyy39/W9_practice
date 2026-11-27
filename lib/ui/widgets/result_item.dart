import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import 'package:w9_practice/ui/theme/theme.dart';

class QuestionResultItem extends StatelessWidget {
  final int questionIndex;
  final Question question;
  final String playerAnswer;

  const QuestionResultItem({
    super.key,
    required this.questionIndex,
    required this.question,
    required this.playerAnswer,
  });

  bool get isCorrect => playerAnswer == question.goodAnswer;

  @override
  Widget build(BuildContext context) {
    final Color statusColor =
        isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Circular Check / Cross Icon
            CircleAvatar(
              radius: 18,
              backgroundColor: statusColor,
              child: Icon(
                isCorrect ? Icons.check : Icons.close,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your answer: $playerAnswer',
                    style: TextStyle(
                      fontSize: 14,
                      color: statusColor,
                    ),
                  ),
                  if (!isCorrect) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Right answer: ${question.goodAnswer}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
