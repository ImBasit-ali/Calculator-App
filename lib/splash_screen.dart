import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_calculator/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Timer(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C1C1C),
      body: Column(
        children: [
          Align(alignment: Alignment.center),
          Expanded(
            child: Container(
              // color: Color(0xffF4A825),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 100),
                child: Column(
                  children: [
                    SizedBox(
                    height: 100,
                ),
                    Center(
                      child: Image(
                        height: 220,
                        width: 220,
                        image: AssetImage('assets/Icon.png'),
                      ),
                    ),
                    RichText(
                      textAlign:TextAlign.center,
                      text: TextSpan(text: 'My',style: TextStyle(color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,),
                      ),
                    ),
                    Text(
                      ' Calculator',
                      style: TextStyle(
                        color:Color(0xffffa00a),
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
