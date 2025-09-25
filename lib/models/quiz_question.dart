class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });

  bool isCorrect(int selectedAnswer) {
    return selectedAnswer == correctAnswer;
  }

  String getCorrectAnswerText() {
    return options[correctAnswer];
  }
}

class QuizResult {
  final int totalQuestions;
  final int correctAnswers;
  final List<int> userAnswers;
  final List<QuizQuestion> questions;

  const QuizResult({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.userAnswers,
    required this.questions,
  });

  double get percentage => (correctAnswers / totalQuestions) * 100;

  String get grade {
    if (percentage >= 90) return 'A';
    if (percentage >= 80) return 'B';
    if (percentage >= 70) return 'C';
    if (percentage >= 60) return 'D';
    return 'F';
  }

  String get feedback {
    if (percentage >= 90) {
      return 'Excellent! You have mastered this topic.';
    } else if (percentage >= 70) {
      return 'Good job! You have a solid understanding.';
    } else if (percentage >= 50) {
      return 'Not bad, but there\'s room for improvement.';
    } else {
      return 'Keep studying and try again.';
    }
  }
}
