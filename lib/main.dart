import 'package:flutter/material.dart';
import 'package:gym_tracker/Screens/Home.dart';
import 'package:gym_tracker/Screens/Workoutadding.dart';
import 'package:gym_tracker/Screens/activityPage.dart';
import 'package:gym_tracker/Screens/mainLayout.dart';
import 'package:gym_tracker/Screens/splashScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Splashscreen(),
    );
  }
}
