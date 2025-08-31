import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:untitled3/home/view/homeScreen.dart';

class Splashhome extends StatefulWidget {
  const Splashhome({super.key});

  @override
  State<Splashhome> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<Splashhome> {
  na() {
    Future.delayed(
      Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homescreen()),
      ),
    );
  }

  @override
  void initState() {
    na();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage("assets/images/img.jpg"),
            ),

            SizedBox(height: 20),
            Text(
              "Cookify",
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Text(
              "Get new recipes easily",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 60,),
            SpinKitThreeBounce(
              color: Colors.white,
              size: 30,
            )
          ],
        ),
      ),
    );
  }
}
