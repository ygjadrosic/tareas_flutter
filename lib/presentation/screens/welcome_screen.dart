import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {

  final String userName;

  const WelcomeScreen({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('¡Bienvenido/a, $userName!', style: const TextStyle(fontSize: 30)),
            const SizedBox(height: 20),
            
          ],
        )),
      );
    
  }
}
