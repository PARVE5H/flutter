import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/my_app.dart';

import 'active_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => ActivePageProvider(), child: MyApp()),
  );
}
