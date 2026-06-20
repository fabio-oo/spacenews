import 'dart:async';

import 'package:flutter/material.dart';

import '../services/session_service.dart';

import 'register_screen.dart';
import 'welcome_screen.dart';

class SplashScreen
    extends StatefulWidget {

  const SplashScreen({
    super.key,
  });

  @override
  State<SplashScreen>
      createState() =>
          _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    start();
  }

  void start() async {

    await Future.delayed(
      const Duration(
        seconds: 3,
      ),
    );

    bool login =
        await SessionService
            .check();

    if (login) {

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder:
              (_) =>
                  const WelcomeScreen(),
        ),
      );

    } else {

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder:
              (_) =>
                  const RegisterScreen(),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      body: Center(

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.public,
              size: 120,
            ),

            const SizedBox(
              height: 20,
            ),

            const Text(
              "SpaceNews Core",
              style: TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}