import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/local_quiz_repository.dart';
import '../../domain/models/question.dart';
import '../../domain/models/quiz_category.dart';
import '../../domain/models/quiz_difficulty.dart';
import '../services/quiz_sound_service.dart';

const int _questionsPerRound = 20;

class QuizController extends ChangeNotifier {
  QuizController({
    required QuizRepository repository,
    QuizSoundService soundService = const QuizSoundService(),
  }) : _repository = repository,
       _soundService = soundService;

  final QuizRepository _repository;
  final QuizSoundService _soundService;

  bool soundEnabled = true;
  bool autoSaveEnabled = true;
  double volume = 0.4;
  QuizDifficulty difficulty = QuizDifficulty.easy;

  int highScore = 0;
  int score = 0;
  int currentIndex = 0;
  int? selectedIndex;
  int timeRemaining = QuizDifficulty.easy.secondsPerQuestion;
  QuizCategory? selectedCategory;

  Timer? _timer;

  List<Question> _questions = const [];
  List<QuizCategory> _categories = const [];

  List<Question> get questions => _questions;
  List<QuizCategory> get categories => _categories;
  String get difficultyLabel => difficulty.label;
  bool get hasStarted => _questions.isNotEmpty;
  bool get isLastQuestion => currentIndex == _questions.length - 1;

  Question get currentQuestion => _questions[currentIndex];

  void loadCategories() {
    _categories = _repository.fetchCategories().map((category) {
      final count = _repository.fetchQuestions(categoryId: category.id).length;
      return QuizCategory(
        id: category.id,
        title: category.title,
        questionCount: count,
        playCount: category.playCount,
        thumbnail: category.thumbnail,
      );
    }).toList();
    notifyListeners();
  }

  bool startQuizForCategory(QuizCategory category) {
    final questions = _buildRoundQuestions(category.id);
    if (questions.isEmpty) {
      return false;
    }

    selectedCategory = category;
    _questions = questions..shuffle();
    score = 0;
    currentIndex = 0;
    selectedIndex = null;
    _resetTimer();
    _startTimer();
    notifyListeners();
    return true;
  }

  bool restartCurrentCategoryQuiz() {
    final category = selectedCategory;
    if (category == null) {
      return false;
    }

    return startQuizForCategory(category);
  }

  void chooseAnswer(int index) {
    if (selectedIndex != null || timeRemaining <= 0) {
      return;
    }

    _stopTimer();
    selectedIndex = index;
    final isCorrect = index == currentQuestion.correctIndex;
    if (isCorrect) {
      score++;
    }
    _soundService.playAnswer(
      isCorrect: isCorrect,
      enabled: soundEnabled,
      volume: volume,
    );
    notifyListeners();
  }

  bool goToNextQuestion() {
    if (selectedIndex == null) {
      return false;
    }

    if (isLastQuestion) {
      if (score > highScore) {
        highScore = score;
      }
      _stopTimer();
      _soundService.playCompleted(enabled: soundEnabled, volume: volume);
      notifyListeners();
      return true;
    }

    currentIndex++;
    selectedIndex = null;
    _resetTimer();
    _startTimer();
    notifyListeners();
    return false;
  }

  void updateSound(bool value) {
    soundEnabled = value;
    _soundService.playTap(enabled: soundEnabled, volume: volume);
    notifyListeners();
  }

  void updateAutoSave(bool value) {
    autoSaveEnabled = value;
    notifyListeners();
  }

  void updateDifficulty(QuizDifficulty value) {
    difficulty = value;
    _resetTimer();
    _soundService.playTap(enabled: soundEnabled, volume: volume);
    notifyListeners();
  }

  void updateVolume(double value) {
    volume = value;
    notifyListeners();
  }

  List<Question> _buildRoundQuestions(String categoryId) {
    final source = List<Question>.from(
      _repository.fetchQuestions(categoryId: categoryId),
    );
    if (source.isEmpty) {
      return const [];
    }

    source.shuffle();
    final total = source.length < _questionsPerRound
        ? source.length
        : _questionsPerRound;
    return source.take(total).toList();
  }

  void _startTimer() {
    _stopTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (selectedIndex != null) {
        timer.cancel();
        return;
      }

      if (timeRemaining > 0) {
        timeRemaining--;
      }

      if (timeRemaining <= 0) {
        selectedIndex = -1;
        timer.cancel();
      }

      notifyListeners();
    });
  }

  void _resetTimer() {
    timeRemaining = difficulty.secondsPerQuestion;
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}
