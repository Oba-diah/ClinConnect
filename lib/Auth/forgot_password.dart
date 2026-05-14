// ignore: unused_import
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:cliniconnect_app/auth/register.dart' hide ElevatedButton; 
import 'package:cliniconnect_app/pages/homepage.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  void goToRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Register()),
    );
  }
bool isPasswordHidden = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,

      appBar: AppBar(
        title: Text('Cliniconnect'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 90),
                child: Text(
                  'Login',
                  style: TextStyle(
                    color: Colors.black26,
                    fontWeight: FontWeight.bold,
                    fontSize: 21.0,
                  ),
                ),
              ),
            ),

            TextField(
              decoration: InputDecoration(
                label: Text('Email'),
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 10),

            TextField(
              obscureText: isPasswordHidden,
              decoration: InputDecoration(
                label: Text('password'),
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(onPressed: () {
                  setState(() {
                    isPasswordHidden = !isPasswordHidden;
                  });
                }, icon: Icon(Icons.remove_red_eye)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const Home()));
              },
              child: Text('login'),
            ),

            SizedBox(height: 10),
            
            const Text("Don't have an account ?"),
            GestureDetector(
              onTap: goToRegister,   
              child: const Text(
                "Register",         
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}