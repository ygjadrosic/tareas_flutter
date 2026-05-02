import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserData {
  final String email;
  final String password;
  final String name;

  UserData({required this.email, required this.password, required this.name});
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final List<UserData> _usersDb = [
    UserData(
      email: 'y.g.jadrosic@gmail.com',
      password: 'password1',
      name: 'Yamila',
    ),
    UserData(
      email: 'cristianmartin_24@hotmail.com',
      password: 'password2',
      name: 'Cristian',
    ),
    UserData(email: 'juanperez@gmail.com', password: 'password3', name: 'Juan'),
  ];

  void login() {
    String userEmail = _usernameController.text;
    String password = _passwordController.text;

    if (userEmail.isEmpty || password.isEmpty) {
      showSnackBar('Por favor, completá ambos campos');
      return;
    }

    if (!userEmail.contains('@') || !userEmail.contains('.')) {
      showSnackBar('Por favor, ingresá un correo electrónico válido');
      return;
    }

    try {
      _usersDb.firstWhere(
        (user) => user.email == userEmail && user.password == password,
      );
      context.go('/albums');
    } catch (e) {
      showSnackBar('Usuario o contraseña incorrectos');
    }
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 250,
                child: TextField(
                  controller: _usernameController,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    hintText: 'User',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: 250,
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    hintText: 'Pass',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                style: ElevatedButton.styleFrom(fixedSize: const Size(200, 50)),
                onPressed: login,
                child: const Text(
                  'Login',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
