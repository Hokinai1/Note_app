// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:note_app/screens/home_screen.dart';
import 'package:note_app/services/database_helper.dart';

 
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _errorMessage;

  @override
void initState() {
  super.initState();
  DatabaseHelper().insertDefaultUser();
}

  Future<bool> _authenticate(String username, String password) async {
    final db = await DatabaseHelper().database;

    final result = await db.query(
      'users',
      where: 'username = ? AND passwordHash = ?',
      whereArgs: [username, password],  // mot de passe en clair
    );

    return result.isNotEmpty;
  }

  void _login() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = 'Veuillez saisir le nom d\'utilisateur et le mot de passe.';
      });
      return;
    }

    final success = await _authenticate(username, password);
      // print('Authentification réussie ? $success');

    if (success) {
      setState(() {
        _errorMessage = null;
      });
      
      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      
    } else {
      setState(() {
        _errorMessage = 'Nom d\'utilisateur ou mot de passe incorrect.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mes Notes')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.0, vertical: 50),
          child: Column(
            children: [
              Image.asset(
                'assets/images/logo.png',
                
                width: 150,
                height: 150,
              ),
              SizedBox(height: 40),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Nom d\'utilisateur',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Mot de passe',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              SizedBox(height: 20),
              if (_errorMessage != null)
                Text(
                  _errorMessage!,
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _login,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: const Color.fromARGB(255, 8, 117, 121),
                ),
                child: Text('Se connecter',
                style: TextStyle(color:Colors.white, fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
