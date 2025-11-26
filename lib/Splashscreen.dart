import 'dart:async';
import 'package:assignment/Loginfile.dart';
import 'package:assignment/SignUpfile.dart';
import 'package:assignment/onboardingscreen.dart';
import 'package:flutter/material.dart';
class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3), (){
      Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder:
          (context)=>Onboardingscreen()),
            (Route<dynamic> route)=>false,
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/images/im1.jpg"),
            ),
            SizedBox(height: 12,),
            Text("Welcome to my project",style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),),
            SizedBox(height: 20,),
            CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
