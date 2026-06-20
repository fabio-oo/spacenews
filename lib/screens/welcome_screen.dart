import 'package:flutter/material.dart';

import '../navigation/main_navigation.dart';

class WelcomeScreen
    extends StatelessWidget {

  const WelcomeScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      body: Stack(

        children: [

          Container(

            decoration:
                const BoxDecoration(

              gradient:
                  LinearGradient(

                begin:
                    Alignment.topCenter,

                end:
                    Alignment.bottomCenter,

                colors: [

                  Color(
                    0xff5B4BFF,
                  ),

                  Color(
                    0xff6D5DF6,
                  ),

                  Colors.white,
                ],
              ),
            ),
          ),

          SafeArea(

            child: Padding(

              padding:
                  const EdgeInsets.all(
                25,
              ),

              child: Column(

                children: [

                  const SizedBox(
                    height: 40,
                  ),

                  Container(

                    width: 110,

                    height: 110,

                    decoration:
                        BoxDecoration(

                      color:
                          Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        35,
                      ),

                      boxShadow: [

                        BoxShadow(

                          blurRadius:
                              40,

                          color:
                              Colors.deepPurple
                                  .withOpacity(
                            .2,
                          ),
                        )
                      ],
                    ),

                    child: const Icon(

                      Icons.public,

                      size: 60,

                      color:
                          Color(
                        0xff5B4BFF,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 40,
                  ),

                  const Text(

                    "Welcome to",

                    style:
                        TextStyle(

                      fontSize:
                          26,

                      color:
                          Colors.white,
                    ),
                  ),

                  const Text(

                    "SpaceNews Core",

                    style:
                        TextStyle(

                      fontSize:
                          40,

                      fontWeight:
                          FontWeight.bold,

                      color:
                          Colors.white,
                    ),
                  ),

                  const SizedBox(
                    height: 50,
                  ),

                  Expanded(

                    child: ClipRRect(

                      borderRadius:
                          BorderRadius.circular(
                        30,
                      ),

                      child: Image.network(

                        "https://images.unsplash.com/photo-1495020689067-958852a7765e",

                        fit:
                            BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 35,
                  ),

                  const Text(

                    "Explore International Space News with Modern Experience",

                    textAlign:
                        TextAlign.center,

                    style:
                        TextStyle(

                      fontSize:
                          18,

                      color:
                          Colors.black87,

                      height:
                          1.7,
                    ),
                  ),

                  const SizedBox(
                    height: 35,
                  ),

                  ElevatedButton(

                    onPressed:
                        () {

                      Navigator.pushReplacement(

                        context,

                        MaterialPageRoute(

                          builder:
                              (_) =>
                                  const MainNavigation(),
                        ),
                      );
                    },

                    child:
                        const Text(

                      "Start Reading",

                      style:
                          TextStyle(

                        fontSize:
                            18,
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 25,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}