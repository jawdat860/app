
import 'package:flutter/material.dart';



class SplashScreen extends StatefulWidget {
  final Widget startWidget;

  const SplashScreen({super.key, required this.startWidget});

  @override
  _SplashScreenState createState() =>
      _SplashScreenState(startWidget: startWidget);
}

class _SplashScreenState extends State<SplashScreen> {
  final Widget startWidget;

  _SplashScreenState({required this.startWidget});
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => startWidget),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
          padding: const EdgeInsetsDirectional.all(80),
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              Image(image: AssetImage("assets/images/logo.png")),
              Spacer(),
              // Text(
              //   "by",
              //   style: TextStyle(
              //       fontSize: 10,
              //       fontWeight: FontWeight.bold,
              //       color: defaultColor),
              // ),
              // Container(
              //     width: 50,
              //     height: 30,
              //     child: Image(
              //       color: defaultColor,
              //       image: AssetImage("assets/images/hadi.png"),
              //     )),
            ],
          )),
    );
  }
}
