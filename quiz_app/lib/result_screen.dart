import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/quiz_screen.dart';
import 'package:quiz_app/result_card.dart';

import 'active_screen.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen(this.selectedAnswers, {super.key});
  List<String> selectedAnswers;
  int? correctAnswers;
  int? totalQuestions = questions.length;

  List<Map<String, Object>> getSummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < selectedAnswers.length; i++) {
      summary.add({
        "question_index": i + 1,
        "question": questions[i].question,
        "correct_answer": questions[i].answers[0],
        "user_answer": selectedAnswers[i],
      });
    }
    return summary;
  }

  void restartQuiz(BuildContext context) {
    final provider = Provider.of<ActivePageProvider>(context, listen: false);
    provider.changeScreen(Quiz());
  }

  @override
  Widget build(context) {
    final summaryData = getSummaryData();
    correctAnswers = summaryData.where((data) {
      return data['user_answer'] == data['correct_answer'];
    }).length;
    return Container(
      decoration: BoxDecoration(color: Colors.deepPurple),
      child: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 8),
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "You answered $correctAnswers out of $totalQuestions questions correctly!",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
              SizedBox(height: 20),
              ResultCard(summaryData),
              SizedBox(height: 20),
              TextButton.icon(
                onPressed: () {
                  restartQuiz(context);
                },
                icon: Icon(
                  Icons.restart_alt_sharp,
                  color: Colors.white,
                  size: 24,
                ),
                label: Text(
                  "Restart Quiz",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
