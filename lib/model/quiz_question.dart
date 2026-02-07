// class QuizQuestion {
//   const QuizQuestion(this.text, this.answers);

//   final String text;
//   final List<String> answers;

//   // correct answer is always answers[0]
//   String getCorrectAnswer() { return answers[0]; }

//   // same effect as above ^^
//   String get correctAnswer => answers[0];
// }

class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;
  final List<String> answers;

  // Added: Returns a NEW list that is shuffled
  List<String> get shuffledAnswers {
    final shuffledList = List.of(answers); // Create a copy
    shuffledList.shuffle();                // Shuffle the copy
    return shuffledList;
  }

  String get correctAnswer => answers[0];
}