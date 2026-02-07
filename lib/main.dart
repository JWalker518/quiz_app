import 'package:flutter/material.dart';
import 'package:quiz_app/quiz_container.dart';


void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter Quiz'),
          backgroundColor: Colors.indigoAccent,
        ),
        body:  QuizContainer(),
      ),
    ),
  );
}
