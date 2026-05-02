import 'package:flutter/material.dart';
//import 'package:hello_world/presentation/screens/tp1.dart';
import 'package:hello_world/core/app_router.dart';
//import 'package:hello_world/login/presentation/login_screen.dart';
//import 'package:hello_world/presentation/screens/welcome_screen.dart';

void main() {
  runApp(const MainApp());
}



class MainApp extends StatelessWidget {
  const MainApp({super.key});
  

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
