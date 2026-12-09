import '../model/answer.dart';
import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: 'q1',
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: 'q2',
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(String questionId, String choice) {
    quiz.answers.removeWhere((answer) => answer.questionId == questionId);
    quiz.answers.add(Answer(questionId: questionId, answerChoice: choice));
  }

  String? getPlayerAnswer(String questionId) {
    for (final answer in quiz.answers) {
      if (answer.questionId == questionId) {
        return answer.answerChoice;
      }
    }
    return null;
  }

  int getScore() {
    int score = 0;
    for (final question in quiz.questions) {
      if (getPlayerAnswer(question.id) == question.goodAnswer) {
        score++;
      }
    }
    return score;
  }

  void resetAnswers() {
    quiz.answers.clear();
  }
}
