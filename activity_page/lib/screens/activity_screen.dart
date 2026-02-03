import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import for Haptics
import '../models/notification_data.dart';
import 'widgets/activity_header.dart';
import 'widgets/activity_tabs.dart';
import 'widgets/notification_card.dart';
import 'widgets/caught_up_message.dart';
// IMPORT YOUR NEW CUSTOM WIDGETS
import 'widgets/custom_date_range_picker.dart'; // The TikTok-style calendar
import 'search_screen.dart'; // <--- NEW: Import the search screen

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  // --- DATA SECTIONS ---
  final List<NotificationData> _todayItems = [
    NotificationData(
      id: 1,
      title: "Action Required:",
      subtitle: "Family Membership",
      description: "Update your membership details for 2026 coverage",
      status: "PENDING",
      time: "2 hours ago",
      action: "Review Membership",
      assetImage: "images/alert.png",
    ),
    NotificationData(
      id: 2,
      title: "Home Nurse Visit",
      subtitle: "",
      description: "Scheduled: 02-05-2025, 10:00 AM",
      status: "UPCOMING",
      time: "12 hours ago",
      action: "View Appointment",
      assetImage: "images/nurse.png",
    ),
    // --- NEW 5th CARD (Doctor Visit) ---
    NotificationData(
      id: 5,
      title: "Home Doctor Visit",
      subtitle: "",
      description: "Scheduled: 02-06-2025, 02:00 PM",
      status: "DOCTOR_VISIT", // Triggers Card 5
      time: "1 hour ago",
      action: "View Appointment",
      assetImage: "images/nurse.png",
    ),
  ];

  final List<NotificationData> _yesterdayItems = [
    NotificationData(
      id: 3,
      title: "Blood Test Results",
      subtitle: "",
      description: "Complete Blood Count (CBC) Panel results are available",
      status: "READY",
      time: "",
      action: "Download PDF",
      assetImage: "images/test.png",
    ),
  ];

  final List<NotificationData> _thisWeekItems = [
    NotificationData(
      id: 4,
      title: "Dermatology Checkup",
      subtitle: "",
      description: "Cancelled by Member",
      status: "CANCELLED",
      time: "",
      action: "Reschedule",
      assetImage: "images/calender.png",
    ),
  ];

  // --- HELPER: Simple Date Formatter ---
  String _formatDate(DateTime date) {
    const List<String> months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return "${months[date.month - 1]} ${date.day}";
  }

  // --- HELPER: SHOW FILTER MODAL ---
  void _showFilterModal() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30.0)),
      ),
      isScrollControlled: true,
      builder: (BuildContext context) {
        // Local state variables
        String selectedSort = 'Newest';
        String selectedType = 'All'; // Default selected
        String selectedPeriod = 'All Dates';
        bool showUrgentOnly = false;

        // To display the picked date result
        String? customDateLabel;

        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {

            // Function to open YOUR Custom Calendar
            Future<void> openCustomCalendar() async {
              // UPDATED: Using your new CustomDateRangePicker
              final DateTimeRange? result = await showModalBottomSheet<DateTimeRange>(
                context: context,
                backgroundColor: Colors.transparent, 
                isScrollControlled: true, 
                builder: (BuildContext ctx) {
                  return CustomDateRangePicker(
                    initialStartDate: DateTime.now(),
                  );
                },
              );

              if (result != null) {
                setModalState(() {
                  selectedPeriod = 'Date Range';
                  customDateLabel = "${_formatDate(result.start)} - ${_formatDate(result.end)}";
                });
              }
            }

            return Padding(
              padding: EdgeInsets.only(
                top: 12.0, 
                left: 24.0, 
                right: 24.0, 
                bottom: MediaQuery.of(context).padding.bottom + 24
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Modal Handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 2. Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Filter Activity",
                        style: TextStyle(
                          fontSize: 24, 
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                          letterSpacing: -0.5,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          setModalState(() {
                             selectedSort = 'Newest';
                             selectedType = 'All';
                             selectedPeriod = 'All Dates';
                             showUrgentOnly = false;
                             customDateLabel = null;
                          });
                        },
                        child: Text(
                          "Reset",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 3. Sort By
                  const Text("Sort By", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
                  const SizedBox(height: 12),
                  Container(
                    height: 52,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F7),
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Stack(
                      children: [
                        Row(
                          children: [
                            Expanded(child: Center(child: Text("Newest First", style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600, fontSize: 15)))),
                            Expanded(child: Center(child: Text("Oldest First", style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600, fontSize: 15)))),
                          ],
                        ),
                        AnimatedAlign(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOutCubic,
                          alignment: selectedSort == 'Newest' ? Alignment.centerLeft : Alignment.centerRight,
                          child: FractionallySizedBox(
                            widthFactor: 0.5,
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF231391), 
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(color: const Color(0xFF231391).withOpacity(0.35), blurRadius: 10, offset: const Offset(0, 4))
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  selectedSort == 'Newest' ? "Newest First" : "Oldest First",
                                  style: const TextStyle(
                                    color: Colors.white, 
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: () { HapticFeedback.selectionClick(); setModalState(() => selectedSort = 'Newest'); })),
                            Expanded(child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: () { HapticFeedback.selectionClick(); setModalState(() => selectedSort = 'Oldest'); })),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 4. Period
                  const Text("Period", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _buildImageChip(
                        assetPath: "images/all_dates.png",
                        label: "All Dates",
                        isSelected: selectedPeriod == 'All Dates',
                        onTap: () => setModalState(() => selectedPeriod = 'All Dates')
                      ),
                      _buildImageChip(
                        assetPath: "images/yesterday.png",
                        label: "Yesterday",
                        isSelected: selectedPeriod == 'Yesterday',
                        onTap: () => setModalState(() => selectedPeriod = 'Yesterday')
                      ),
                      _buildImageChip(
                        assetPath: "images/last_week.png",
                        label: "Last Week",
                        isSelected: selectedPeriod == 'Last Week',
                        onTap: () => setModalState(() => selectedPeriod = 'Last Week')
                      ),
                      _buildImageChip(
                        assetPath: "images/last_month.png",
                        label: "Last Month",
                        isSelected: selectedPeriod == 'Last Month',
                        onTap: () => setModalState(() => selectedPeriod = 'Last Month')
                      ),
                      _buildImageChip(
                        assetPath: "images/date_range.png",
                        label: (selectedPeriod == 'Date Range' && customDateLabel != null) 
                               ? customDateLabel! 
                               : "Date Range", 
                        isSelected: selectedPeriod == 'Date Range', 
                        onTap: () async {
                          setModalState(() => selectedPeriod = 'Date Range');
                          await openCustomCalendar();
                        }
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // 5. Type Section (GHOST TICK ANIMATION)
                  const Text("Type", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _buildTypeChip("All", selectedType == 'All', () => setModalState(() => selectedType = 'All')),
                      _buildTypeChip("Appointments", selectedType == 'Appointments', () => setModalState(() => selectedType = 'Appointments')),
                      _buildTypeChip("Payments", selectedType == 'Payments', () => setModalState(() => selectedType = 'Payments')),
                      _buildTypeChip("Reports", selectedType == 'Reports', () => setModalState(() => selectedType = 'Reports')),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // 6. Urgent Toggle
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: Colors.grey.shade100)),
                    ),
                    child: SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text("Show Urgent Only", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
                      activeColor: const Color(0xFF231391),
                      value: showUrgentOnly,
                      onChanged: (bool value) {
                        HapticFeedback.selectionClick();
                        setModalState(() {
                          showUrgentOnly = value;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 7. Apply Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        HapticFeedback.mediumImpact();
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF231391), 
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        elevation: 8, 
                        shadowColor: const Color(0xFF231391).withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        "Apply Filters",
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- WIDGET: Image Chip ---
  Widget _buildImageChip({
    required String assetPath, 
    required String label, 
    required bool isSelected, 
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF231391) : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              assetPath,
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- WIDGET: Type Chip (Ghost Tick Animation) ---
  Widget _buildTypeChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350), 
        curve: Curves.easeInOutCubic, 
        // Big padding
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), 
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF231391) : const Color(0xFFF5F5F7),
          borderRadius: BorderRadius.circular(20), 
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // "Ghost Tick" -> Expands empty space to simulate the tick animation
            AnimatedSize(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOutCubic,
              child: SizedBox(
                width: isSelected ? 8 : 0, // Opens up 8px of invisible space
              ),
            ),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOutCubic,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Container(
                height: 1,
                color: Colors.grey.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ActivityHeader(
                // --- HERE IS THE UPDATE FOR THE SEARCH BUTTON ---
                onSearchTap: () {
                  HapticFeedback.selectionClick();
                  
                  // 1. Combine all data lists into one list for searching
                  final allNotifications = [
                    ..._todayItems,
                    ..._yesterdayItems,
                    ..._thisWeekItems,
                  ];

                  // 2. Navigate to Search Screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SearchScreen(
                        allNotifications: allNotifications,
                      ),
                    ),
                  );
                },
                // -----------------------------------------------
                onFilterTap: () { _showFilterModal(); },
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: ActivityTabs(),
            ),
            const SizedBox(height: 8),
            Divider(height: 1, thickness: 1, color: Colors.grey.withOpacity(0.2)),
            const SizedBox(height: 45),
            if (_todayItems.isNotEmpty) ...[
              _buildSectionHeader("Today"),
              ..._todayItems.map((item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: NotificationCard(data: item),
              )),
              const SizedBox(height: 10),
            ],
            if (_yesterdayItems.isNotEmpty) ...[
              _buildSectionHeader("Yesterday"),
              ..._yesterdayItems.map((item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: NotificationCard(data: item),
              )),
              const SizedBox(height: 10),
            ],
            if (_thisWeekItems.isNotEmpty) ...[
              _buildSectionHeader("This Week"),
              ..._thisWeekItems.map((item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: NotificationCard(data: item),
              )),
              const SizedBox(height: 20),
            ],
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: CaughtUpMessage(),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}