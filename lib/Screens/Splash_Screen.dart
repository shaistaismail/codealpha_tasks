

import 'dart:async';

import 'package:flashcard_quize_app/Screens/Login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => LoginScreen(),));
    });
    
  }
  @override
  Widget build(BuildContext context) {
     return  Scaffold(
       backgroundColor: Colors.lightBlueAccent,
       body:  Center(child: Text('Quize App',style: TextStyle(fontSize: 24, color: Colors.white),)),
     );
  }
}