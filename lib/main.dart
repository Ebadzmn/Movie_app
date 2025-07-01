import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_application/feature/home/views/screeens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFF1F1D2B),
          useMaterial3: true,
        ),
        home: HomeScreen());
  }
}
