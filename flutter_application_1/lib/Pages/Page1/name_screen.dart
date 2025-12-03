import 'package:flutter/material.dart';

import '../../ui_shared.dart';
import '../Page2/age_screen.dart';
import 'widgets/name_header.dart';
import 'widgets/name_title.dart';
import 'widgets/name_form.dart';

class NameScreen extends StatefulWidget {
  NameScreen({super.key});

  @override
  State<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends State<NameScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _first = TextEditingController();
  final TextEditingController _last = TextEditingController();

  late AnimationController _c;
  late Animation<double> _p;

  final FocusNode _firstNode = FocusNode();
  final FocusNode _lastNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _p = Tween<double>(begin: 0, end: 0.33).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOut),
    );
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    _first.dispose();
    _last.dispose();
    _firstNode.dispose();
    _lastNode.dispose();
    super.dispose();
  }

  void _next() {
    if (_first.text.trim().isEmpty || _last.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter full name')),
      );
      return;
    }
    Navigator.push(context, fadeSlideRoute(AgeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 26.0,
            vertical: 22.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NameHeader(progressAnimation: _p),
              const SizedBox(height: 40),
              const NameTitle(),
              const SizedBox(height: 32),
              NameForm(
                firstController: _first,
                lastController: _last,
                firstNode: _firstNode,
                lastNode: _lastNode,
                onNext: _next,
              ),
              const Spacer(),
              FloatingGradientButton(onTap: _next),
            ],
          ),
        ),
      ),
    );
  }
}
