import 'package:flutter/material.dart';
import 'package:shopping_list_app/widgets/grocery_list.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 93, 64, 204),
          brightness: Brightness.dark,
          surface: Color(0xFF1E1B29),
        ),
        scaffoldBackgroundColor: Color(0xFF121212),
      ),
      home: GroceryList(),
    );
  }
}
