import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/answer_button.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/result_screen.dart';

import 'active_screen.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});
  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  List<String> selectedAnswers = [];
  var currentQuestionIndex = 0;

  answerQuestion(String answeredOption) {
    final provider = Provider.of<ActivePageProvider>(context, listen: false);

    selectedAnswers.add(answeredOption);
    if (selectedAnswers.length == questions.length) {
      provider.changeScreen(ResultScreen(selectedAnswers));
      selectedAnswers = [];
      currentQuestionIndex = 0;
    }
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];
    return Container(
      decoration: BoxDecoration(color: Colors.deepPurple),
      child: Center(
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 8),
          padding: EdgeInsets.symmetric(horizontal: 12),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                currentQuestion.question,
                textAlign: TextAlign.center,
                style: GoogleFonts.lato(
                  color: Colors.grey.shade200,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              SizedBox(height: 10),
              ...currentQuestion.getShuffledAnswers().map((answer) {
                return AnswerButton(answer, () {
                  answerQuestion(answer);
                });
              }),
            ],
          ),
        ),
      ),
    );
  }
}
