import 'package:bio_arable_organix/screens/signup_page.dart';
import 'package:bio_arable_organix/style/color.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: BackButton(color: Colors.white),
          centerTitle: true,
          backgroundColor:AppColors.primaryColor,
          title: Text('Login', style:TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900
          ),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                labelText: "Email",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(
              height: 30,
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                labelText: "Password",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25)),
                filled: true,
                fillColor: Colors.white,
              ),
              obscureText: true,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              child: Text("Login"),
              onPressed: () {

                print("Email: ${emailController.text}");
              },
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context,  MaterialPageRoute(builder: (_) => SignupPage()) );
              },
               child: Text("Don't have an account? Sign up"),
            ),
          ],
        ),
      ),
    );
  }
}
