import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class ForgotPasswordScreen
    extends StatefulWidget {

  const ForgotPasswordScreen({
    super.key,
  });

  @override
  State<ForgotPasswordScreen>
      createState() =>
          _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<
        ForgotPasswordScreen> {

  final email =
      TextEditingController();

  bool loading =
      false;

  Future send() async {

    if (email.text.isEmpty) {

      ScaffoldMessenger.of(
              context)

          .showSnackBar(

        const SnackBar(

          content:

              Text(
            "Masukkan email",
          ),
        ),
      );

      return;
    }

    setState(() {
      loading =
          true;
    });

    String? result =

        await AuthService
            .reset(

      email.text
          .trim(),
    );

    setState(() {
      loading =
          false;
    });

    if (!mounted)
      return;

////////////////////////////////////////////////
/// SUCCESS
////////////////////////////////////////////////

    if (result ==
        null) {

      ScaffoldMessenger.of(
              context)

          .showSnackBar(

        const SnackBar(

          content:

              Text(
            "Reset password berhasil dikirim",
          ),
        ),
      );

      await Future.delayed(
        const Duration(
          seconds:
              1,
        ),
      );

      if (mounted) {
        Navigator.pop(
            context);
      }
    }

////////////////////////////////////////////////
/// ERROR
////////////////////////////////////////////////

    else {

      ScaffoldMessenger.of(
              context)

          .showSnackBar(

        SnackBar(

          content:

              Text(
            result,
          ),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(
        0xffF6F8FC,
      ),

      body:

          SafeArea(

        child:

            SingleChildScrollView(

          padding:

              const EdgeInsets.all(
                  28),

          child:

              Column(

            children: [

              const SizedBox(
                height:
                    70,
              ),

              Container(

                width:
                    130,

                height:
                    130,

                decoration:
                    BoxDecoration(

                  color:
                      Colors
                          .deepPurple,

                  borderRadius:
                      BorderRadius.circular(
                          35),
                ),

                child:
                    const Icon(

                  Icons
                      .lock_reset,

                  size:
                      60,

                  color:
                      Colors.white,
                ),
              ),

              const SizedBox(
                height:
                    30,
              ),

              const Text(

                "Forgot Password",

                style:
                    TextStyle(

                  fontSize:
                      30,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height:
                    12,
              ),

              const Text(

                "Enter your email to receive reset link",

                textAlign:
                    TextAlign.center,
              ),

              const SizedBox(
                height:
                    45,
              ),

              TextField(

                controller:
                    email,

                keyboardType:
                    TextInputType
                        .emailAddress,

                decoration:
                    InputDecoration(

                  prefixIcon:
                      const Icon(
                    Icons.email,
                  ),

                  labelText:
                      "Email",

                  filled:
                      true,

                  fillColor:
                      Colors.white,

                  border:
                      OutlineInputBorder(

                    borderRadius:
                        BorderRadius.circular(
                            18),

                    borderSide:
                        BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(
                height:
                    35,
              ),

              SizedBox(

                width:
                    double.infinity,

                height:
                    60,

                child:

                    ElevatedButton(

                  onPressed:

                      loading
                          ? null
                          : send,

                  style:
                      ElevatedButton
                          .styleFrom(

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                              18),
                    ),
                  ),

                  child:

                      loading

                          ? const CircularProgressIndicator(
                              color:
                                  Colors.white,
                            )

                          : const Text(

                              "Send to Email",

                              style:
                                  TextStyle(
                                fontSize:
                                    18,
                              ),
                            ),
                ),
              ),

              const SizedBox(
                height:
                    15,
              ),

              TextButton(

                onPressed:
                    () {

                  Navigator.pop(
                      context);
                },

                child:
                    const Text(
                  "Back to Login",
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}