import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/notification_data.dart';
import 'widgets/notification_card.dart';

class SearchScreen extends StatefulWidget {
  final List<NotificationData> allNotifications;

  const SearchScreen({super.key, required this.allNotifications});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  
  // This list will hold the results
  List<NotificationData> _filteredItems = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    // Auto-focus the search field when the screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _runSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _filteredItems = [];
      });
      return;
    }

    setState(() {
      _isSearching = true;
      // Filter logic: Check Title, Description, or Subtitle
      _filteredItems = widget.allNotifications.where((item) {
        final q = query.toLowerCase();
        return item.title.toLowerCase().contains(q) ||
               item.description.toLowerCase().contains(q) ||
               item.subtitle.toLowerCase().contains(q) ||
               item.status.toLowerCase().contains(q);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // --- 1. Custom Search Header ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.1))),
              ),
              child: Row(
                children: [
                  // Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      color: Colors.transparent, // Hitbox
                      child: const Icon(Icons.arrow_back_ios_new, size: 22),
                    ),
                  ),
                  const SizedBox(width: 8),
                  
                  // Search Field
                  Expanded(
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F2F7), // Standard iOS grey input
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: _searchController,
                        focusNode: _focusNode,
                        onChanged: _runSearch,
                        style: const TextStyle(
                          fontSize: 17, 
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        cursorColor: const Color(0xFF231391), // Your App Blue
                        decoration: InputDecoration(
                          hintText: "Search activity...",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 17,
                          ),
                          prefixIcon: Icon(
                            Icons.search, 
                            color: Colors.grey.shade500, 
                            size: 22
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? GestureDetector(
                                  onTap: () {
                                    _searchController.clear();
                                    _runSearch('');
                                    HapticFeedback.selectionClick();
                                  },
                                  child: Icon(Icons.cancel, color: Colors.grey.shade500, size: 20),
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- 2. Search Results ---
            Expanded(
              child: _buildBody(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    // Case A: User hasn't typed anything yet
    if (!_isSearching) {
      return Center(
        child: Text(
          "Type to search",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade400,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    // Case B: User typed, but no matches found
    if (_filteredItems.isEmpty) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            "No results found",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    }

    // Case C: Results found
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      itemCount: _filteredItems.length,
      itemBuilder: (context, index) {
        final item = _filteredItems[index];
        return NotificationCard(data: item);
      },
    );
  }
}