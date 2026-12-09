import 'package:flutter/material.dart';

import '../../model/question.dart';
import '../theme/theme.dart';

class QuestionResult extends StatelessWidget {
  const QuestionResult({
    super.key,
    required this.question,
    required this.playerAnswer,
  });

  final Question question;
  final String? playerAnswer;

  @override
  Widget build(BuildContext context) {
    bool isCorrect = playerAnswer == question.goodAnswer;
    Color statusColor = isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F3F8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: statusColor,
            child: Icon(
              isCorrect ? Icons.check : Icons.close,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your answer: ${playerAnswer ?? "None"}',
                  style: TextStyle(
                    fontSize: 14,
                    color: statusColor,
                  ),
                ),
                if (!isCorrect)
                  Text(
                    'Right answer: ${question.goodAnswer}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
