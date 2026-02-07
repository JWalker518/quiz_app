import 'package:flutter/material.dart';
import 'package:quiz_app/screen_controller.dart';

class QuizContainer extends StatelessWidget {
  const QuizContainer({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.lightBlueAccent,
            Colors.indigo,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ScreenController(nextScreen: Screen.start),
    );
  }
}