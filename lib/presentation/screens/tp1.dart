import 'package:flutter/material.dart';

class Exercise1 extends StatefulWidget {
  const Exercise1({super.key});

  @override
  State<Exercise1> createState() => Exercise1State();
}

class Exercise1State extends State<Exercise1> {
  String currentText = 'Hola';
  Color currentColor = Colors.black;
  double currentFontSize = 30;

  void changeToRed() {
    setState(() {
      currentColor = Colors.red;
    });
  }

  void changeToBlue() {
    setState(() {
      currentColor = Colors.blue;
    });
  }

  void deleteText() {
    setState(() {
      currentText = '';
    });
  }

  void showText() {
    setState(() {
      currentText = 'Hola';
      currentColor = Colors.black;
      currentFontSize = 30;
    });
  }

  void increaseFontSize() {
    setState(() {
      currentFontSize += 1;
    });
  }

  void decreaseFontSize() {
    setState(() {
      currentFontSize -= 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: currentColor,
                  fontSize: currentFontSize,
                  fontFamily: 'serif',
                ),
              ),
          
              const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: ElevatedButton(onPressed: showText, child: const Text('Show', style: TextStyle(fontSize: 20),))),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: deleteText,
                      child: const Text('Delete', style: TextStyle(fontSize: 20),)),
                    ),
                  
  
                ],
              ),
          
              const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: changeToRed,
                      child: const Text('Red', style: TextStyle(fontSize: 20),)
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: changeToBlue,
                      child: const Text('Blue', style: TextStyle(fontSize: 20),),
                    ),
                  ),
                ],
              ),
          
              const SizedBox(height: 20),
          
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: increaseFontSize,
                      child: const Text('+', style: TextStyle(fontSize: 20),),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: decreaseFontSize,
                      child: const Text('-', style: TextStyle(fontSize: 20),),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
