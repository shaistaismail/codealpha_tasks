import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/flashcard_provider.dart';


class ResultScreen
    extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Text("Quiz Result", style: TextStyle(color: Colors.black),),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            Text(
              " ${provider.userId}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Score: ${provider.score} / ${provider.questions.length}",
              style: TextStyle(
                fontSize: 30,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {

                provider.resetQuiz();

                Navigator.pop(context);
              },
              child: Text(
                "Restart Quiz", style: TextStyle(fontSize: 24, backgroundColor: Colors.lightBlueAccent),
              ),
            ),
          ],
        ),
      ),
    );
  }
}