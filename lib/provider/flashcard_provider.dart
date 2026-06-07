import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/flashcard_model.dart';


class QuizProvider extends ChangeNotifier {
  String userId = '';

  List<QuestionModel> questions = [];

  int currentQuestionIndex = 0;

  int score = 0;

  Future<void> login(String id) async {
    userId = id;

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    await prefs.setString('userId', id);

    notifyListeners();
  }

  Future<void> loadQuestions() async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String? data =
    prefs.getString('questions');

    if (data != null) {
      List decoded = jsonDecode(data);

      questions = decoded
          .map(
            (e) => QuestionModel.fromMap(e),
      )
          .toList();
    }

    notifyListeners();
  }

  Future<void> saveQuestions() async {
    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    List data =
    questions.map((e) => e.toMap()).toList();

    prefs.setString(
      'questions',
      jsonEncode(data),
    );
  }

  void addQuestion(
      String question,
      String answer,
      ) {
    questions.add(
      QuestionModel(
        question: question,
        correctAnswer: answer,
      ),
    );

    saveQuestions();

    notifyListeners();
  }

  void editQuestion(
      int index,
      String newQuestion,
      String newAnswer,
      ) {
    questions[index].question =
        newQuestion;

    questions[index].correctAnswer =
        newAnswer;

    saveQuestions();

    notifyListeners();
  }

  void deleteQuestion(int index) {
    questions.removeAt(index);

    if (currentQuestionIndex >=
        questions.length &&
        questions.isNotEmpty) {
      currentQuestionIndex =
          questions.length - 1;
    }

    saveQuestions();

    notifyListeners();
  }

  void toggleFavorite(int index) {
    questions[index].isFavorite =
    !questions[index].isFavorite;

    saveQuestions();

    notifyListeners();
  }

  void checkAnswer(String userAnswer) {
    String correct =
    questions[currentQuestionIndex]
        .correctAnswer
        .trim()
        .toLowerCase();

    if (userAnswer.trim().toLowerCase() ==
        correct) {
      score++;
    }

    notifyListeners();
  }

  bool nextQuestion() {
    if (currentQuestionIndex <
        questions.length - 1) {
      currentQuestionIndex++;

      notifyListeners();

      return true;
    }

    return false;
  }

  void resetQuiz() {
    currentQuestionIndex = 0;

    score = 0;

    notifyListeners();
  }

  List<QuestionModel> get favoriteQuestions {
    return questions
        .where((e) => e.isFavorite)
        .toList();
  }
}