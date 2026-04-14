enum QuizDifficulty { easy, medium, hard }

extension QuizDifficultyX on QuizDifficulty {
  String get label {
    switch (this) {
      case QuizDifficulty.easy:
        return 'Dễ';
      case QuizDifficulty.medium:
        return 'Trung bình';
      case QuizDifficulty.hard:
        return 'Khó';
    }
  }

  int get secondsPerQuestion {
    switch (this) {
      case QuizDifficulty.easy:
        return 30;
      case QuizDifficulty.medium:
        return 20;
      case QuizDifficulty.hard:
        return 10;
    }
  }
}
