import 'package:flutter/material.dart';

class IntegrationTestExample extends StatelessWidget {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  IntegrationTestExample({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Login')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                key: Key('usernameField'),
                controller: usernameController,
                decoration: InputDecoration(labelText: 'Username'),
              ),
              TextField(
                key: Key('passwordField'),
                controller: passwordController,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                key: Key('loginButton'),
                onPressed: () {
                  
                  if (usernameController.text == 'testuser' && passwordController.text == 'testpass') {
                   
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Successful!')));
                  }else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Failed!')));
                }
                },
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}