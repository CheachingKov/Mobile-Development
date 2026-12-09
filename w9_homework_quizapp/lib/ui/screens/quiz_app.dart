import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';
import 'welcome/welcome_screen.dart';

enum QuizScreenState { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizScreenState currentScreen = QuizScreenState.welcome;
  int currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      widget.quizService.resetAnswers();
      currentQuestionIndex = 0;
      currentScreen = QuizScreenState.question;
    });
  }

  void onAnswerSelected(String answer) {
    final questions = widget.quizService.quiz.questions;
    final currentQuestion = questions[currentQuestionIndex];
    widget.quizService.setPlayerAnswer(currentQuestion.id, answer);

    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        currentScreen = QuizScreenState.result;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      widget.quizService.resetAnswers();
      currentQuestionIndex = 0;
      currentScreen = QuizScreenState.welcome;
    });
  }

  Widget _buildScreen() {
    switch (currentScreen) {
      case QuizScreenState.welcome:
        return WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
      case QuizScreenState.question:
        return QuestionScreen(
          question: widget.quizService.quiz.questions[currentQuestionIndex],
          onAnswerSelected: onAnswerSelected,
        );
      case QuizScreenState.result:
        return ResultScreen(
          quiz: widget.quizService.quiz,
          score: widget.quizService.getScore(),
          onReStartPressed: onReStartPressed,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: _buildScreen(),
        ),
      ),
    );
  }
}
