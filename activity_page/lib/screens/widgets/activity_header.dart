import 'package:flutter/material.dart';

class ActivityHeader extends StatelessWidget {
  // NEW: Added these to handle clicks
  final VoidCallback? onSearchTap;
  final VoidCallback? onFilterTap;

  const ActivityHeader({
    super.key,
    this.onSearchTap,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // --- Search Button ---
        IconButton(
          onPressed: onSearchTap, // Now executes the function passed from parent
          icon: Image.asset(
            'images/search.png',
            width: 24,
            height: 24,
          ),
        ),
        
        const Spacer(),
        
        // --- "Activity" Title ---
        const Text(
          "Activity",
          style: TextStyle(
            fontSize: 28, 
            fontWeight: FontWeight.w600, 
            color: Colors.black,
          ),
        ),
        
        const Spacer(),
        
        // --- Filter Button ---
        IconButton(
          onPressed: onFilterTap, // Now executes the function passed from parent
          icon: Image.asset(
            'images/filter.png',
            width: 24,
            height: 24,
          ),
        ),
      ],
    );
  }
}