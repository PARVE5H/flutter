import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton(this.answer, this.onTap, {super.key});
  final String answer;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.horizontal(
              left: Radius.circular(8),
              right: Radius.circular(8),
            ),
          ),
          foregroundColor: Colors.white,
          backgroundColor: Colors.deepPurple.shade700,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Text(
            answer,
            style: TextStyle(fontSize: 20),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
