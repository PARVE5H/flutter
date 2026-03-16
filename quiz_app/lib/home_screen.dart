import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'active_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final activePageContext = Provider.of<ActivePageProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Quiz App",
          style: GoogleFonts.lato(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: Colors.deepPurple.shade700,
      ),
      body: activePageContext.activeScreen,
    );
  }
}
