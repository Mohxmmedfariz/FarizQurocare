import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'calendar_grid.dart';

class MonthYearCalendarPicker extends StatefulWidget {
  final DateTime initial;
  final int minYear;
  final int maxYear;

  const MonthYearCalendarPicker({
    super.key,
    required this.initial,
    required this.minYear,
    required this.maxYear,
  });

  @override
  State<MonthYearCalendarPicker> createState() =>
      _MonthYearCalendarPickerState();
}

class _MonthYearCalendarPickerState extends State<MonthYearCalendarPicker> {
  late int _month;
  late int _year;

  late FixedExtentScrollController _monthCtrl;
  late FixedExtentScrollController _yearCtrl;

  static const List<String> _monthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec'
  ];

  @override
  void initState() {
    super.initState();
    _month = widget.initial.month;
    _year = widget.initial.year;

    _monthCtrl = FixedExtentScrollController(initialItem: _month - 1);
    _yearCtrl =
        FixedExtentScrollController(initialItem: _year - widget.minYear);
  }

  @override
  void dispose() {
    _monthCtrl.dispose();
    _yearCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color themePrimary = Color(0xFF2F24A5);
    const double itemExtent = 46;
    const double pickerHeight = 180;

    return Column(
      children: [
        const SizedBox(height: 8),
        Container(
          width: 40,
          height: 5,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(height: 8),

        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
          child: Row(
            children: [
              const Text(
                'Select Date',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.pop<DateTime?>(context, null),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),

        // Month & Year wheels
        SizedBox(
          height: pickerHeight,
          child: Row(
            children: [
              Expanded(
                child: CupertinoPicker(
                  scrollController: _monthCtrl,
                  itemExtent: itemExtent,
                  useMagnifier: true,
                  magnification: 1.12,
                  squeeze: 1.15,
                  onSelectedItemChanged: (int i) =>
                      setState(() => _month = i + 1),
                  children: List<Widget>.generate(
                    12,
                    (int i) => Center(
                      child: Text(
                        _monthNames[i],
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: CupertinoPicker(
                  scrollController: _yearCtrl,
                  itemExtent: itemExtent,
                  useMagnifier: true,
                  magnification: 1.12,
                  squeeze: 1.15,
                  onSelectedItemChanged: (int i) =>
                      setState(() => _year = widget.minYear + i),
                  children: List<Widget>.generate(
                    widget.maxYear - widget.minYear + 1,
                    (int i) => Center(
                      child: Text(
                        '${widget.minYear + i}',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),
        Text(
          '${_monthNames[_month - 1]} $_year',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: CalendarGrid(
            year: _year,
            month: _month,
            onSelect: (int day) {
              final DateTime now = DateTime.now();
              final DateTime picked = DateTime(_year, _month, day);

              if (picked.isAfter(DateTime(now.year, now.month, now.day))) {
                return;
              }
              Navigator.pop<DateTime>(context, picked);
            },
          ),
        ),

        const Spacer(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: themePrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final DateTime now = DateTime.now();
                final int clampedDay =
                    (_year == now.year && _month == now.month)
                        ? now.day
                        : 1;
                final DateTime picked =
                    DateTime(_year, _month, clampedDay);
                Navigator.pop<DateTime>(context, picked);
              },
              child: const Text('Done'),
            ),
          ),
        ),
      ],
    );
  }
}
