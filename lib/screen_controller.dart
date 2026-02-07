// Screen is a type, it is a name for a set of values
// Enum creates it, a type is something like int or bool
import 'package:flutter/material.dart';
import 'package:quiz_app/model/quiz_question.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/result_screen.dart';
import 'package:quiz_app/start_screen.dart';
import 'package:quiz_app/data/questions.dart';

enum Screen { start, question, result }

// late means 'I promise this variable will have a value
// by the time we use it.'
late Screen currScreen;
late Widget screenWidget;

class ScreenController extends StatefulWidget {
  ScreenController({required Screen nextScreen, super.key}) {
    currScreen = nextScreen;
  }

  @override
  State<ScreenController> createState() => _ScreenControllerState();
}

class _ScreenControllerState extends State<ScreenController> {

  final List<QuizQuestion> shuffledQuestions = List.of(questions);
  List<String> selectedAnswers = [];

  @override
  void initState() {
    super.initState();
    shuffledQuestions.shuffle();
  }


  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == shuffledQuestions.length) {
      setState(() {
        currScreen = Screen.result;
      });
    }
  }


  void switchScreen() {
    setState(() {
      if (currScreen == Screen.start) {
        currScreen = Screen.question;
      }
    });
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers = [];     // Clear the list
      currScreen = Screen.start; // Go back to the beginning
    }
    );
  }


  @override
  Widget build(BuildContext context) {
    // Use a local variable to decide what to show
    Widget activeScreen;

    if (currScreen == Screen.start) {
      activeScreen = StartScreen(switchScreen);
    } else if (currScreen == Screen.question) {
      // IMPORTANT: Pass the shuffled list to the QuestionScreen
      activeScreen = QuestionScreen(
        chooseAnswer, 
        shuffledQuestions: shuffledQuestions, // Pass the randomized list
      );
    } else {
      activeScreen = ResultScreen(
        chosenAnswers: selectedAnswers,
        shuffledQuestions: shuffledQuestions,
        onRestart: restartQuiz,
      );
    }

    return activeScreen;
  }
}
