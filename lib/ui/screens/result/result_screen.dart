import 'package:flutter/material.dart';
import 'package:w9_practice/model/quiz.dart';
import '../../widgets/app_button.dart';
import '../../widgets/result_item.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen(
      {super.key,
      required this.onReStartPressed,
      required this.quiz,
      required this.selectedAnswers});

  final VoidCallback onReStartPressed;
  final Quiz quiz;
  final List<String> selectedAnswers;

  int get score {
    int total = 0;
    for (int i = 0; i < quiz.questions.length; i++) {
      if (selectedAnswers[i] == quiz.questions[i].goodAnswer) {
        total++;
      }
    }
    return total;
  } // To be replaced with actual score logic

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("You got $score on ${quiz.questions.length} questions!",
              style: const TextStyle(fontSize: 25, color: Colors.white)),
          const SizedBox(height: 30),
          // Reusable QuestionResultItem list
          for (int i = 0; i < quiz.questions.length; i++)
            QuestionResultItem(
              questionIndex: i,
              question: quiz.questions[i],
              playerAnswer: selectedAnswers[i],
            ),
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          )
        ],
      ),
    );
  }
}
