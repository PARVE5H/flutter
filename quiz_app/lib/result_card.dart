import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  const ResultCard(this.summaryData, {super.key});
  final List<Map<String, Object>> summaryData;

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(color: Colors.deepPurple),
      child: SizedBox(
        height: 400,
        child: SingleChildScrollView(
          child: Column(
            children: [
              ...summaryData.map((data) {
                return Container(
                  margin: EdgeInsets.symmetric(vertical: 3),
                  padding: EdgeInsets.only(
                    left: 10,
                    right: 8,
                    top: 6,
                    bottom: 4,
                  ),
                  decoration: BoxDecoration(
                    color: data["user_answer"] == data["correct_answer"]
                        ? Colors.green.shade700
                        : Colors.red.shade700,
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${(data["question_index"]).toString()}. ${data["question"] as String}",
                              textAlign: TextAlign.start,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Your Answer: ${data['user_answer'] as String}",
                        textAlign: TextAlign.start,
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                      Text(
                        "Correct Answer: ${data["correct_answer"] as String}",
                        textAlign: TextAlign.start,
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
