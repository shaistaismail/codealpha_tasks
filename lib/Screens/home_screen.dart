import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/flashcard_provider.dart';


import 'faverite_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  final questionController =
  TextEditingController();

  final answerController =
  TextEditingController();

  final userAnswerController =
  TextEditingController();

  final searchController =
  TextEditingController();

  List filteredQuestions = [];

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await Provider.of<QuizProvider>(
        context,
        listen: false,
      ).loadQuestions();

      filteredQuestions =
          Provider.of<QuizProvider>(
            context,
            listen: false,
          ).questions;

      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<QuizProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
        title:
        Text(" ${provider.userId}"),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      FavoriteScreen(),
                ),
              );
            },
            icon: Icon(Icons.favorite),
          ),
        ],
      ),

      floatingActionButton:
      FloatingActionButton(
        backgroundColor: Colors.lightBlueAccent,
        onPressed: () {
          showAddDialog(provider);
        },
        child: Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // Search
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Question",
                prefixIcon:
                Icon(Icons.search),
                border:
                OutlineInputBorder(),
              ),
              onChanged: (value) {
                filteredQuestions = provider
                    .questions
                    .where((q) => q.question
                    .toLowerCase()
                    .contains(value
                    .toLowerCase()))
                    .toList();

                setState(() {});
              },
            ),

            SizedBox(height: 20),

            Expanded(
              child: filteredQuestions
                  .isEmpty
                  ? Center(
                child: Text(
                  "No Questions",
                ),
              )
                  : ListView.builder(
                itemCount:
                filteredQuestions
                    .length,
                itemBuilder:
                    (context, index) {
                  final question =
                  filteredQuestions[
                  index];

                  return Card(color: Colors.lightBlueAccent,
                    child: ListTile(
                      title: Text(
                        question.question,
                      ),

                      subtitle: Text(
                        "Answer: ${question.correctAnswer}",
                      ),

                      leading: IconButton(
                        onPressed: () {

                          int originalIndex =
                          provider
                              .questions
                              .indexOf(
                              question);

                          provider
                              .toggleFavorite(
                            originalIndex,
                          );
                        },
                        icon: Icon(
                          question
                              .isFavorite
                              ? Icons
                              .favorite
                              : Icons
                              .favorite_border,
                          color:
                          Colors.red,
                        ),
                      ),

                      trailing: Row(
                        mainAxisSize:
                        MainAxisSize
                            .min,
                        children: [

                          // Edit
                          IconButton(
                            onPressed:
                                () {

                              int originalIndex =
                              provider
                                  .questions
                                  .indexOf(
                                  question);

                              questionController
                                  .text =
                                  question
                                      .question;

                              answerController
                                  .text =
                                  question
                                      .correctAnswer;

                              showEditDialog(
                                provider,
                                originalIndex,
                              );
                            },
                            icon: Icon(
                              Icons.edit,
                            ),
                          ),

                          // Delete
                          IconButton(
                            onPressed:
                                () {

                              int originalIndex =
                              provider
                                  .questions
                                  .indexOf(
                                  question);

                              provider
                                  .deleteQuestion(
                                originalIndex,
                              );

                              filteredQuestions =
                                  provider
                                      .questions;

                              setState(
                                      () {});
                            },
                            icon: Icon(
                              Icons
                                  .delete,
                              color:
                              Colors
                                  .red,
                            ),
                          ),
                        ],
                      ),

                      onTap: () {

                        provider
                            .currentQuestionIndex =
                            provider
                                .questions
                                .indexOf(
                                question);

                        startQuiz(
                          provider,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showAddDialog(
      QuizProvider provider) {
    questionController.clear();

    answerController.clear();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Colors.amber.shade100,
          title: Text("Add Question"),

          content: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [

              TextField(
                controller:
                questionController,
                decoration:
                InputDecoration(
                  suffixIcon: Icon(Icons.quiz_sharp, color: Colors.lightBlueAccent,),
                  focusColor: Colors.lightBlueAccent,
                  labelText: "Question",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  )
                ),
              ),

              SizedBox(height: 10),
              TextField(
                controller:
                answerController,
                decoration:
                InputDecoration(
                  suffixIcon: Icon(Icons.question_answer, color: Colors.lightBlueAccent,),
                  focusColor: Colors.lightBlueAccent,
                  labelText: "Answer",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  )
                ),
              ),
            ],
          ),

          actions: [

            ElevatedButton(
              style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightBlueAccent,
        ),
              onPressed: () {

                provider.addQuestion(
                  questionController.text,
                  answerController.text,
                );

                filteredQuestions =
                    provider.questions;

                setState(() {});

                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }

  void showEditDialog(
      QuizProvider provider,
      int index,
      ) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Edit Question"),

          content: Column(
            mainAxisSize:
            MainAxisSize.min,
            children: [

              TextField(
                controller:
                questionController,
              ),

              SizedBox(height: 10),

              TextField(
                controller:
                answerController,
              ),
            ],
          ),

          actions: [

            ElevatedButton(
              onPressed: () {

                provider.editQuestion(
                  index,
                  questionController.text,
                  answerController.text,
                );

                filteredQuestions =
                    provider.questions;

                setState(() {});

                Navigator.pop(context);
              },
              child: Text("Update"),
            ),
          ],
        );
      },
    );
  }

  void startQuiz(
      QuizProvider provider) {
    userAnswerController.clear();

    showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text("Quiz"),
              content: Column(
                mainAxisSize:
                MainAxisSize.min,
                children: [

                  Text(
                    provider
                        .questions[provider
                        .currentQuestionIndex]
                        .question,
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),

                  SizedBox(height: 20),

                  TextField(
                    controller:
                    userAnswerController,
                    decoration:
                    InputDecoration(
                      suffixIcon: Icon(Icons.keyboard_double_arrow_right_outlined, size: 20, color: Colors.lightBlueAccent,),
                      labelText:
                      "Your Answer",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                      )
                    ),
                  ),
                ],
              ),

              actions: [

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlueAccent,
                    elevation: 2.0,
            ), onPressed: () {

                    provider.checkAnswer(
                      userAnswerController
                          .text,
                    );

                    bool hasNext =
                    provider
                        .nextQuestion();

                    userAnswerController
                        .clear();

                    if (!hasNext) {

                      Navigator.pop(
                          context);

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ResultScreen(),
                        ),
                      );
                    }

                    setState(() {});
                  },
                  child: Text("Next"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}