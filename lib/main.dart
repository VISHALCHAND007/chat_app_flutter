import 'package:chat_app/screens/auth_screen.dart';
import 'package:chat_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final colorScheme = ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 54, 17, 145));

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      theme: ThemeData().copyWith(
        colorScheme: colorScheme,
        textTheme: GoogleFonts.ubuntuTextTheme()
      ),
      darkTheme: ThemeData.dark().copyWith(
          brightness: Brightness.dark,
          colorScheme: colorScheme,
          textTheme: GoogleFonts.ubuntuTextTheme()
      ),
      home: const AuthScreen(),
    );
  }
}
