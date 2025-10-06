import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:blinkit_ui_task/screens/onboading_screen.dart';
import 'package:flutter/material.dart';


void main() {

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blinkit Clone',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:FlutterSplashScreen.fadeIn(
        animationDuration: Duration(seconds: 1),
        backgroundColor: Color(0xFFF7CB45),

        childWidget: SizedBox(
          height: 200,
          width: 200,
          child: Image.asset("assets/splashimage.png"),
        ),
        onAnimationEnd: () => debugPrint("On Fade In End"),
        nextScreen: OnboadingScreen() ,
      ),

    );
  }

}