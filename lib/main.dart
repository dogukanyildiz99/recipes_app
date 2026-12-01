import 'package:flutter/material.dart';
import 'package:recipes_app/pages/home_page.dart';
import 'package:recipes_app/pages/login_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipes_app/theme/app_colors.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.darkGreen,
          ),
          useMaterial3: true,
          appBarTheme: AppBarTheme(
            titleTextStyle: GoogleFonts.lato(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            ),
          ),
        ),
        initialRoute: "/login",
        routes: {
          "/login" :(context) => LoginPage(),
          "/home" :(context) => HomePage(),
        },
    );
  }
}