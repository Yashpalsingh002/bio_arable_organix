import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../style/color.dart';
import 'main_screen.dart';

class splacescreen extends StatefulWidget{
  @override
  State<splacescreen> createState() => _splacescreenState();
}

class _splacescreenState extends State<splacescreen> {
  @override
  void initState(){
    Timer(Duration(seconds: 1),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MainScreen()));
    });
  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: Container(
       height:double.infinity,
       color: AppColors.primaryColor,
child: Center(
    child: RichText(
      text: TextSpan(
        text: 'Welcome To! ', // Default text
        style: TextStyle(color: Colors.blue, fontSize: 20),
        children: [
          TextSpan(
            text: 'Bio Arable Organix ',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          ),

        ],
      ),
    ),       ),
     )
   );

  }
}