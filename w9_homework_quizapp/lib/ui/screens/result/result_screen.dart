import 'package:flutter/material.dart';

import '../../../model/quiz.dart';
import '../../widgets/app_button.dart';
import '../../widgets/question_result.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.quiz,
    required this.score,
    required this.onReStartPressed,
  });

  final Quiz quiz;
  final int score;
  final VoidCallback onReStartPressed;

  String? _getPlayerAnswer(String questionId) {
    for (final answer in quiz.answers) {
      if (answer.questionId == questionId) {
        return answer.answerChoice;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "You got $score on ${quiz.questions.length} questions",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 25),
            ...quiz.questions.map(
              (question) => QuestionResult(
                question: question,
                playerAnswer: _getPlayerAnswer(question.id),
              ),
            ),
            const SizedBox(height: 20),
            AppButton(
              "Restart Quiz",
              onTap: onReStartPressed,
              icon: Icons.restart_alt,
            ),
          ],
        ),
      ),
    );
  }
}
