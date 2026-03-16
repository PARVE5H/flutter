import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/questions_screen.dart';

import 'active_screen.dart';

class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    final activePageContext = Provider.of<ActivePageProvider>(context);
    return Container(
      decoration: BoxDecoration(color: Colors.deepPurple),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/quiz-logo.png',
              width: 225,
              color: Color.fromARGB(208, 255, 255, 255),
            ),
            SizedBox(height: 20),
            Text(
              "Learn Flutter the fun way!",
              style: GoogleFonts.lato(color: Colors.white, fontSize: 25),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
                activePageContext.changeScreen(QuestionsScreen());
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.deepPurple.shade700,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.horizontal(
                    left: Radius.circular(8),
                    right: Radius.circular(8),
                  ),
                ),
              ),
              icon: Icon(Icons.quiz, color: Colors.white, size: 25.00),
              label: Text(
                "Start Quiz ",
                style: GoogleFonts.lato(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
