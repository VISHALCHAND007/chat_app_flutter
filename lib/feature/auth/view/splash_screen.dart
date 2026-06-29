import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          Image.asset('assets/images/chat.png'),
          const SizedBox(height: 40,),
          const CircularProgressIndicator()
        ],
      ),
    );
  }
}
