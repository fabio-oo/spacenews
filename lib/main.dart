import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';

import 'firebase_options.dart';

import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions
            .currentPlatform,
  );

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,

      title:
          "SpaceNews Core",

      theme: ThemeData(
        useMaterial3: true,

        fontFamily:
            GoogleFonts.poppins()
                .fontFamily,

        colorScheme:
            ColorScheme.fromSeed(
          seedColor:
              const Color(
            0xff5B4BFF,
          ),
        ),

        scaffoldBackgroundColor:
            const Color(
          0xffF8F9FE,
        ),

        elevatedButtonTheme:
            ElevatedButtonThemeData(
          style:
              ElevatedButton.styleFrom(
            backgroundColor:
                const Color(
              0xff5B4BFF,
            ),

            foregroundColor:
                Colors.white,

            minimumSize:
                const Size(
              double.infinity,
              60,
            ),

            shape:
                RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(
                18,
              ),
            ),
          ),
        ),
      ),

      themeMode:ThemeMode.system,

      darkTheme: ThemeData.dark().copyWith(
        useMaterial3:true,

      ),

      home:
          const SplashScreen(),
    );
  }
}