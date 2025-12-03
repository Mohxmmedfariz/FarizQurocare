import 'package:flutter/material.dart';

import '../../ui_shared.dart';
import '../Page3/source_screen.dart';
import 'widgets/age_header.dart';
import 'widgets/age_dob_row.dart';
import 'widgets/month_year_calendar_picker.dart';

class AgeScreen extends StatefulWidget {
  AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController dd = TextEditingController();
  final TextEditingController mm = TextEditingController();
  final TextEditingController yy = TextEditingController();

  late AnimationController _c;
  late Animation<double> _p;

  final FocusNode _ddNode = FocusNode();
  final FocusNode _mmNode = FocusNode();
  final FocusNode _yyNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _p = Tween<double>(begin: 0.33, end: 0.66).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOut),
    );
    _c.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_ddNode);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    dd.dispose();
    mm.dispose();
    yy.dispose();
    _ddNode.dispose();
    _mmNode.dispose();
    _yyNode.dispose();
    super.dispose();
  }

  void _next() {
    if (yy.text.trim().length != 4 ||
        mm.text.trim().isEmpty ||
        dd.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter complete DOB')),
      );
      return;
    }
    Navigator.push(context, fadeSlideRoute(SourceScreen()));
  }

  Future<void> _openDateBottomSheet() async {
    DateTime initial = DateTime.now();
    final int? y = int.tryParse(yy.text);
    final int? m = int.tryParse(mm.text);
    final int? d = int.tryParse(dd.text);

    if (y != null && m != null && d != null) {
      try {
        initial = DateTime(y, m, d);
      } catch (_) {}
    }

    final selected = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (ctx) => FractionallySizedBox(
        heightFactor: 0.92,
        child: MonthYearCalendarPicker(
          initial: initial,
          minYear: 1900,
          maxYear: DateTime.now().year,
        ),
      ),
    );

    if (selected != null) {
      setState(() {
        dd.text = selected.day.toString().padLeft(2, '0');
        mm.text = selected.month.toString().padLeft(2, '0');
        yy.text = selected.year.toString();
      });
    }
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
              AgeHeader(progressAnimation: _p),
              const SizedBox(height: 40),
              const Text(
                'How old are you?🤔',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 32),
              AgeDobRow(
                ddController: dd,
                mmController: mm,
                yyController: yy,
                ddNode: _ddNode,
                mmNode: _mmNode,
                yyNode: _yyNode,
                onOpenCalendar: _openDateBottomSheet,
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
