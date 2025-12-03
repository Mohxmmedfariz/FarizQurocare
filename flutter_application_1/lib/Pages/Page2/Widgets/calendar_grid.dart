import 'package:flutter/material.dart';

class CalendarGrid extends StatelessWidget {
  final int year;
  final int month;
  final void Function(int day) onSelect;

  const CalendarGrid({
    super.key,
    required this.year,
    required this.month,
    required this.onSelect,
  });

  int _daysInMonth(int y, int m) {
    final DateTime firstOfNext =
        (m == 12) ? DateTime(y + 1, 1, 1) : DateTime(y, m + 1, 1);
    return firstOfNext.subtract(const Duration(days: 1)).day;
  }

  int _firstWeekdayOfMonth(int y, int m) {
    return DateTime(y, m, 1).weekday; // Monday=1 ... Sunday=7
  }

  @override
  Widget build(BuildContext context) {
    final int daysInThisMonth = _daysInMonth(year, month);
    final int firstWk = _firstWeekdayOfMonth(year, month);

    final int prevMonthYear = month == 1 ? year - 1 : year;
    final int prevMonth = month == 1 ? 12 : month - 1;
    final int daysInPrevMonth =
        _daysInMonth(prevMonthYear, prevMonth);

    final DateTime now = DateTime.now();
    final DateTime today =
        DateTime(now.year, now.month, now.day);

    final List<Widget> tiles = <Widget>[];

    const List<String> labels = <String>[
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun'
    ];
    tiles.addAll(
      labels.map(
        (String e) => Center(
          child: Text(
            e,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );

    // Previous month faded
    for (int i = 1; i < firstWk; i++) {
      final int dayNum = daysInPrevMonth - (firstWk - 1) + i;
      tiles.add(
        Center(
          child: Text(
            '$dayNum',
            style: TextStyle(
              color: Colors.grey.withOpacity(0.35),
            ),
          ),
        ),
      );
    }

    // Current month
    for (int d = 1; d <= daysInThisMonth; d++) {
      final DateTime date = DateTime(year, month, d);
      final bool isFuture = date.isAfter(today);

      tiles.add(
        GestureDetector(
          onTap: isFuture ? null : () => onSelect(d),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isFuture
                  ? Colors.grey.shade200
                  : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey.shade300),
            ),
            alignment: Alignment.center,
            child: Text(
              '$d',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isFuture ? Colors.grey : Colors.black,
              ),
            ),
          ),
        ),
      );
    }

    // Next month faded
    final int cellsAfterHeader = tiles.length - labels.length;
    final int remainder = cellsAfterHeader % 7;
    if (remainder != 0) {
      final int toAdd = 7 - remainder;
      for (int i = 1; i <= toAdd; i++) {
        tiles.add(
          Center(
            child: Text(
              '$i',
              style: TextStyle(
                color: Colors.grey.withOpacity(0.35),
              ),
            ),
          ),
        );
      }
    }

    return Column(
      children: [
        GridView.count(
          crossAxisCount: 7,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          children: labels
              .map(
                (String e) => Center(
                  child: Text(
                    e,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 6),
        GridView.count(
          crossAxisCount: 7,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          children: tiles.skip(7).toList(),
        ),
      ],
    );
  }
}
