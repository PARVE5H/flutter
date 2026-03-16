import 'package:flutter/material.dart';
import 'package:my_app2/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Dice Roller',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),

          // centerTitle: true,
          backgroundColor: Colors.deepPurple.shade500,
        ),
        body: GradientContainer([
          Color(0xFF5D40CC),
          Color.fromARGB(50, 24, 14, 65),
        ]),
      ),
    ),
  );
}
