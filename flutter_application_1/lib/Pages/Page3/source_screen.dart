import 'package:flutter/material.dart';

import '../../ui_shared.dart';
import 'widgets/source_header.dart';
import 'widgets/source_option_tile.dart';

class SourceScreen extends StatefulWidget {
  SourceScreen({super.key});

  @override
  State<SourceScreen> createState() => _SourceScreenState();
}

class _SourceScreenState extends State<SourceScreen>
    with SingleTickerProviderStateMixin {
  final List<String> selected = <String>[];

  final List<String> options = <String>[
    'Social Media',
    'Google Search',
    'Referral',
    'Others',
  ];

  late AnimationController _c;
  late Animation<double> _p;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _p = Tween<double>(begin: 0.66, end: 1.0).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOut),
    );
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _finish(BuildContext context) {
    if (selected.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose at least one option')),
      );
      return;
    }
    Navigator.popUntil(context, (Route<dynamic> r) => r.isFirst);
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
              SourceHeader(progressAnimation: _p),
              const SizedBox(height: 40),
              const Text(
                'So how did you bump into Qurocare? 🥰',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 28),
              ...options.map((String o) {
                final bool sel = selected.contains(o);
                return SourceOptionTile(
                  title: o,
                  selected: sel,
                  onTap: () {
                    setState(() {
                      if (sel) {
                        selected.remove(o);
                      } else {
                        selected.add(o);
                      }
                    });
                  },
                );
              }).toList(),
              const Spacer(),
              FloatingGradientButton(
                onTap: () => _finish(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
