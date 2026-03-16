import 'dart:math';

import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var activeDiceImage = 'assets/images/dice-6.png';
  final random = Random();
  void rollDice() {
    int imageCounter = random.nextInt(6) + 1;
    setState(() {
      activeDiceImage = 'assets/images/dice-$imageCounter.png';
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(activeDiceImage, width: 200),
        SizedBox(height: 42),
        ElevatedButton(
          onPressed: rollDice,
          style: ElevatedButton.styleFrom(
            // padding: EdgeInsets.all(2),
            padding: EdgeInsets.only(top: 10, left: 25, right: 25, bottom: 10),
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            textStyle: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
          ),
          child: Text("Roll Dice 🎲"),
        ),
      ],
    );
  }
}
