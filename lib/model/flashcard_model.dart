class QuestionModel {
  String question;
  String correctAnswer;
  bool isFavorite;

  QuestionModel({
    required this.question,
    required this.correctAnswer,
    this.isFavorite = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'question': question,
      'correctAnswer': correctAnswer,
      'isFavorite': isFavorite,
    };
  }

  factory QuestionModel.fromMap(
      Map<String, dynamic> map) {
    return QuestionModel(
      question: map['question'],
      correctAnswer: map['correctAnswer'],
      isFavorite:
      map['isFavorite'] ?? false,
    );
  }
}