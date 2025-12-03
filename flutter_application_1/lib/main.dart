import 'package:flutter/material.dart';
import 'Pages/Page1/name_screen.dart';

void main() => runApp(const QurocareApp());

class QurocareApp extends StatelessWidget {
  const QurocareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Qurocare Onboarding',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Poppins'),
      home: NameScreen(),
    );
  }
}
