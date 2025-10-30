import 'dart:async';
import 'package:flutter/material.dart';
import 'package:myth_buster/main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    
    Timer( 
      const Duration (seconds: 3) ,
      () {
      
          Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>  Home(),
          )
          );
     
    
      
    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Image.asset(
           "assets/images/logo.png",
           width: 450,
           height: 450,
           fit: BoxFit.contain,
          ),
          ]
         
        ),
      ),
    );
  }
}