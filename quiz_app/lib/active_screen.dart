import 'package:flutter/material.dart';
import 'package:quiz_app/quiz_screen.dart';

class ActivePageProvider extends ChangeNotifier {
  Widget _activeScreen = Quiz();
  Widget get activeScreen => _activeScreen;

  void changeScreen(Widget newScreen) {
    _activeScreen = newScreen;
    notifyListeners();
  }
}
