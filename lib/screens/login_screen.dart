import 'package:flutter/material.dart';

import '../services/auth_service.dart';

import '../services/session_service.dart';

import 'forgot_password_screen.dart';
import 'welcome_screen.dart';

class LoginScreen
    extends StatefulWidget {

  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen>
      createState() =>
          _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final email =
      TextEditingController();

  final pass =
      TextEditingController();

  Future login() async {

    String? result =
        await AuthService.login(

      email:
          email.text,

      password:
          pass.text,
    );

    if (result ==
        null) {

      await SessionService
          .saveLogin();

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(
          builder:
              (_) =>
                  const WelcomeScreen(),
        ),
      );

    } else {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        SnackBar(
          content:
              Text(result),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      body: Padding(

        padding:
            const EdgeInsets.all(
                20),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.public,
              size: 120,
            ),

            TextField(
              controller:
                  email,

              decoration:
                  const InputDecoration(
                labelText:
                    "Email",
              ),
            ),

            const SizedBox(
              height: 15,
            ),

            TextField(

              controller:
                  pass,

              obscureText:
                  true,

              decoration:
                  const InputDecoration(
                labelText:
                    "Password",
              ),
            ),

            Align(

              alignment:
                  Alignment
                      .centerRight,

              child:
                  TextButton(

                onPressed:
                    () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(
                      builder:
                          (_) =>
                              const ForgotPasswordScreen(),
                    ),
                  );
                },

                child:
                    const Text(
                  "Forgot Password?",
                ),
              ),
            ),

            ElevatedButton(

              onPressed:
                  login,

              child:
                  const Text(
                "Login",
              ),
            )
          ],
        ),
      ),
    );
  }
}