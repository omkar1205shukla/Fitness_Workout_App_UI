import 'package:fitness_workout_ui/view/login/on_boarding_view.dart';
import 'package:flutter/material.dart';

import 'common/color_extension.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workout Fitness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: "Quicksand",
        colorScheme: ColorScheme.fromSeed(seedColor: OColor.primary),
        useMaterial3: false,
      ),
      // home: const MenuView(),
      home: const OnBoardingView(),
    );
  }
}
