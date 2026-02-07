
import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen(this.onSelectAnswer, {super.key, required this.shuffledQuestions});

  final void Function(String answer) onSelectAnswer;
  final List<QuizQuestion> shuffledQuestions; // Add this line

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int questionIndex = 0;

  void answerQuestion(String answer) {
    setState(() {
      widget.onSelectAnswer(answer);
      questionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.shuffledQuestions[questionIndex];

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Question ${questionIndex + 1}'),
          Text(
            currentQuestion.text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24
            ),
            textAlign: TextAlign.center,
          ),

          for (String ans in currentQuestion.shuffledAnswers)
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: SizedBox(
                width: 200,
                child: ElevatedButton(
                  onPressed: () {
                    answerQuestion(ans);
                  },
                  child: Text(
                    ans,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
