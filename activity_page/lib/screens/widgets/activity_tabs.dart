import 'package:flutter/material.dart';

class ActivityTabs extends StatefulWidget {
  // FIXED: Added 'const' here. 
  // This allows you to use the widget inside 'const' lists (like children: const []) without errors.
  const ActivityTabs({super.key});

  @override
  _ActivityTabsState createState() => _ActivityTabsState();
}

class _ActivityTabsState extends State<ActivityTabs> {
  // 1. Setup the specific tabs you requested
  final List<String> tabs = [
    'All', 
    'Appointments', 
    'Payments', 
    'Reports'
  ];
  
  // Default selected tab
  String selectedTab = 'All';

  @override
  Widget build(BuildContext context) {
    return Container(
      // RESTORED: Height set back to 48 (Your perfect preference)
      height: 48,
      // Added const here for optimization
      margin: const EdgeInsets.symmetric(vertical: 10), 
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        // RESTORED: Left padding set back to 10
        padding: const EdgeInsets.only(left: 10), 
        itemBuilder: (context, index) {
          final String currentTab = tabs[index];
          final bool isSelected = selectedTab == currentTab;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTab = currentTab;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200), // Smooth color fade
              // CHANGE: Decreased spacing between tabs from 12 to 8
              margin: const EdgeInsets.only(right: 8), 
              // RESTORED: Width padding set back to 25
              padding: const EdgeInsets.symmetric(horizontal: 25), 
              decoration: BoxDecoration(
                // UPDATED: Active color changed to #231391 as requested
                color: isSelected ? const Color(0xFF231391) : const Color(0xFFE8E8E8),
                borderRadius: BorderRadius.circular(30), // 3. "Perfect circle" (Pill) shape
              ),
              child: Center(
                child: Text(
                  currentTab,
                  style: const TextStyle(
                    // 4. "Make the text to be white" (for both active and inactive)
                    color: Colors.white, 
                    // RESTORED: Font size 18.5
                    fontSize: 18.5, 
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}