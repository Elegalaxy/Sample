import 'package:flutter/material.dart';
import 'package:sample/Music.dart';
import 'Finance.dart';
import 'Social.dart';
import 'Tuition.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: TuitionPage(),
      // home: MusicPlayer(),
      // home: SocialPage(),
      home: FinancePage(),
    );
  }
}
