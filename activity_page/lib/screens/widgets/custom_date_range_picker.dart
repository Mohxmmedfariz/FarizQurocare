import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomDateRangePicker extends StatefulWidget {
  final DateTime initialStartDate;
  final DateTime? initialEndDate;

  const CustomDateRangePicker({
    super.key,
    required this.initialStartDate,
    this.initialEndDate,
  });

  @override
  State<CustomDateRangePicker> createState() => _CustomDateRangePickerState();
}

class _CustomDateRangePickerState extends State<CustomDateRangePicker> {
  DateTime? _startDate;
  DateTime? _endDate;
  final Color _primaryColor = const Color(0xFF231391);
  late final Color _rangeColor = _primaryColor.withOpacity(0.1);
  final DateTime _today = DateTime.now();

  // --- DIMENSIONS ---
  final double _circleSize = 45.0;      
  final double _rangeHeight = 42.0;     
  late final double _rangeRadius = _rangeHeight / 2.0; 

  @override
  void initState() {
    super.initState();
    _startDate = null;
    _endDate = null;
  }

  void _onDayTapped(DateTime day) {
    if (day.isAfter(_today)) return; 

    HapticFeedback.selectionClick();
    setState(() {
      if (_startDate == null) {
        _startDate = day;
        _endDate = null;
      } else if (_endDate == null) {
        if (day.isBefore(_startDate!)) {
          _endDate = _startDate;
          _startDate = day;
        } else if (day.isAfter(_startDate!)) {
          _endDate = day;
        } else {
          _startDate = null; 
        }
      } else {
        _startDate = day;
        _endDate = null;
      }
    });
  }

  // Helper to format individual dates
  String _formatSingleDate(DateTime date, bool showYear) {
    const List<String> months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    if (showYear) {
      return "${date.day} ${months[date.month - 1]} ${date.year}";
    } else {
      return "${date.day} ${months[date.month - 1]}";
    }
  }

  String _formatMonthYear(DateTime date) {
     const List<String> months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return "${months[date.month - 1]} ${date.year}";
  }

  bool _isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isInRange(DateTime day) {
    if (_startDate == null || _endDate == null) return false;
    return day.isAfter(_startDate!) && day.isBefore(_endDate!);
  }

  @override
  Widget build(BuildContext context) {
    final firstMonth = DateTime(_today.year, _today.month - 6);
    final lastMonth = _today;
    final monthCount = (lastMonth.year - firstMonth.year) * 12 + lastMonth.month - firstMonth.month + 1;

    // --- LOGIC: Conditional Date Label ---
    String rangeLabel = "";
    if (_startDate != null) {
      if (_endDate != null) {
        // If years are different, show year for both. 
        // If years are same, hide year for both.
        bool showYear = _startDate!.year != _endDate!.year;
        rangeLabel = "${_formatSingleDate(_startDate!, showYear)} - ${_formatSingleDate(_endDate!, showYear)}";
      } else {
        // Only start date selected -> Show year to be descriptive
        rangeLabel = _formatSingleDate(_startDate!, true);
      }
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // --- Header ---
          SizedBox(
            height: 60,
            // CHANGE: Force full width so the Stack covers the whole header area
            width: double.infinity, 
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Text(
                  "Select date range",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                // CHANGE: Now positioned relative to the full width of the card
                Positioned(
                  right: 16, // Added padding so it's not glued to the very edge
                  top: 5,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
          
          // --- Days of Week ---
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Text("Sun", style: TextStyle(color: Colors.grey)),
                Text("Mon", style: TextStyle(color: Colors.grey)),
                Text("Tue", style: TextStyle(color: Colors.grey)),
                Text("Wed", style: TextStyle(color: Colors.grey)),
                Text("Thu", style: TextStyle(color: Colors.grey)),
                Text("Fri", style: TextStyle(color: Colors.grey)),
                Text("Sat", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          Divider(height: 1, color: Colors.grey.shade200),
          
          // --- Calendar List ---
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: monthCount,
              itemBuilder: (context, index) {
                final month = DateTime(lastMonth.year, lastMonth.month - index);
                return _buildMonth(month);
              },
            ),
          ),
          // --- Footer ---
          Container(
            padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 50.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(color: Colors.grey.shade200, width: 1),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 8),
                if (rangeLabel.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Text(
                      rangeLabel,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (_startDate != null && _endDate != null)
                        ? () {
                            HapticFeedback.mediumImpact();
                            Navigator.pop(
                                context, DateTimeRange(start: _startDate!, end: _endDate!));
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryColor,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: _primaryColor.withOpacity(0.5),
                      disabledForegroundColor: Colors.white.withOpacity(0.8),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Confirm",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonth(DateTime month) {
    final daysInMonth = DateUtils.getDaysInMonth(month.year, month.month);
    final firstDayOfMonth = DateTime(month.year, month.month, 1);
    final int weekdayOffset = firstDayOfMonth.weekday % 7;

    final List<Widget> dayWidgets = [];
    for (int i = 0; i < weekdayOffset; i++) {
      dayWidgets.add(const SizedBox());
    }
    for (int i = 1; i <= daysInMonth; i++) {
      final day = DateTime(month.year, month.month, i);
      dayWidgets.add(_buildDayCell(day));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Center(
            child: Text(
              _formatMonthYear(month),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 7,
          mainAxisSpacing: 0,
          crossAxisSpacing: 0,
          children: dayWidgets,
        ),
      ],
    );
  }

  Widget _buildDayCell(DateTime day) {
    final isFutureDay = day.isAfter(_today);
    final isToday = _isSameDay(day, _today);
    
    // --- Text Style ---
    if (isFutureDay) {
      return Center(
        child: Text(
          "${day.day}",
          style: TextStyle(
              color: Colors.grey.shade300, fontWeight: FontWeight.w500, fontSize: 16),
        ),
      );
    }

    bool isStartDate = _isSameDay(day, _startDate);
    bool isEndDate = _isSameDay(day, _endDate);
    bool isInRange = _isInRange(day);
    bool isRange = _startDate != null && _endDate != null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double height = constraints.maxHeight; 
        
        // --- Layer 1: Range Fill ---
        Widget rangeFill = const SizedBox();
        if (isRange && (isStartDate || isEndDate || isInRange)) {
          if (!(isStartDate && isEndDate)) {
            // It's a range selection
            final double overlap = 10.0;
            double left = 0;
            double right = 0;
            BorderRadiusGeometry borderRadius = BorderRadius.zero;

            if (isStartDate) {
              left = (width / 2) - overlap; 
              right = 0;
              borderRadius = BorderRadius.horizontal(left: Radius.circular(_rangeRadius));
            } else if (isEndDate) {
              left = 0;
              right = (width / 2) - overlap;
              borderRadius = BorderRadius.horizontal(right: Radius.circular(_rangeRadius));
            } else {
              left = 0;
              right = 0;
            }

            rangeFill = Positioned(
              top: (height - _rangeHeight) / 2, 
              height: _rangeHeight,
              left: left,
              right: right,
              child: Container(
                decoration: BoxDecoration(
                  color: _rangeColor,
                  borderRadius: borderRadius,
                ),
              ),
            );
          }
        }

        // --- Layer 2: Selection Circle ---
        Widget selectionCircle = const SizedBox();
        if (isStartDate || isEndDate) {
          selectionCircle = Center(
            child: Container(
              width: _circleSize,
              height: _circleSize,
              decoration: BoxDecoration(
                color: _primaryColor,
                shape: BoxShape.circle,
              ),
            ),
          );
        }

        // --- Layer 3: Today Indicator ---
        Widget todayIndicator = isToday
            ? Center(
                child: Container(
                  width: _circleSize,
                  height: _circleSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                ),
              )
            : const SizedBox();
        
        // --- Layer 4: Text ---
        TextStyle textStyle = (isStartDate || isEndDate)
            ? const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
            : const TextStyle(
                color: Colors.black87, fontWeight: FontWeight.w500, fontSize: 16);

        Widget dayText = Center(
          child: Text("${day.day}", style: textStyle),
        );

        return GestureDetector(
          onTap: () => _onDayTapped(day),
          child: Stack(
            children: [
              rangeFill,
              todayIndicator,
              selectionCircle,
              dayText,
            ],
          ),
        );
      },
    );
  }
}