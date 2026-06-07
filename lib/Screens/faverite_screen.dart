import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/flashcard_provider.dart';

class FavoriteScreen
    extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Text("Favorite Questions"),
      ),

      body: provider
          .favoriteQuestions.isEmpty
          ? Center(
        child:
        Text("No Favorites"),
      )
          : ListView.builder(
        itemCount: provider
            .favoriteQuestions
            .length,
        itemBuilder:
            (context, index) {
          final question = provider
              .favoriteQuestions[index];

          return Card(
            child: ListTile(
              title:
              Text(question.question),

              subtitle: Text(
                question
                    .correctAnswer,
              ),

              trailing: Icon(
                Icons.favorite,
                color: Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}