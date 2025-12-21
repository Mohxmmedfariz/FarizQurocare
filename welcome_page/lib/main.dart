import 'dart:math' as math;
import 'package:flutter/material.dart';

import 'widgets/welcome_bottom_panel.dart';
import 'widgets/welcome_car_hero.dart';
import 'widgets/welcome_header_logo.dart';
import 'widgets/welcome_text_block.dart';
import 'widgets/welcome_continue_button.dart';

void main() => runApp(const QurocareApp());

class QurocareApp extends StatelessWidget {
  const QurocareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomeFirstTimeScreen(),
    );
  }
}

class WelcomeFirstTimeScreen extends StatelessWidget {
  const WelcomeFirstTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, constraints) {
          const double designW = 375;
          const double designH = 812;

          final double screenH = constraints.maxHeight;
          final double scale = screenH / designH;
          final double scaledW = designW * scale;

          return Center(
            child: SizedBox(
              width: scaledW,
              height: screenH,
              child: Transform.scale(
                scale: scale,
                alignment: Alignment.topCenter,
                child: const _WelcomeDesign(),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WelcomeDesign extends StatelessWidget {
  const _WelcomeDesign();

  @override
  Widget build(BuildContext context) {
    const double designW = 375;
    const double designH = 812;

    return SizedBox(
      width: designW,
      height: designH,
      child: Stack(
        children: [
          // 1) Full background gradient (EXACT)
          Container(
            width: designW,
            height: designH,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(255, 253, 253, 253),
                  Color.fromARGB(255, 255, 255, 255),
                ],
              ),
            ),
          ),

          // extracted widgets (order preserved)
          const WelcomeBottomPanel(),
          const WelcomeCarHero(),
          const WelcomeHeaderLogo(),
          const WelcomeTextBlock(),
          const WelcomeContinueButton(),
        ],
      ),
    );
  }
}
