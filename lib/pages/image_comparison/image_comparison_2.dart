import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

/// Screen that forces landscape orientation and shows date-time comparison UI
class ImageComparison2 extends StatefulWidget {
  const ImageComparison2({Key? key}) : super(key: key);

  @override
  State<ImageComparison2> createState() => _ImageComparison2State();
}

class _ImageComparison2State extends State<ImageComparison2> {
  /// A single list of JSON-like maps, each containing:
  ///   - dateTime: DateTime
  ///   - imageUrl: String
  final List<Map<String, dynamic>> _items = [
    {
      'dateTime': DateTime(2024, 1, 1, 10, 30),
      'imageUrl':
          'https://www.shutterstock.com/image-photo/light-beauty-portrait-young-asian-260nw-2480755569.jpg',
    },
    {
      'dateTime': DateTime(2024, 1, 2, 14, 45),
      'imageUrl':
          'https://www.shutterstock.com/image-photo/beautiful-young-woman-clean-fresh-260nw-2476523289.jpg',
    },
    {
      'dateTime': DateTime(2024, 1, 3, 9, 15),
      'imageUrl':
          'https://www.shutterstock.com/shutterstock/photos/2080080004/display_1500/stock-photo-profile-side-view-portrait-of-attractive-cheerful-girl-demonstrating-copy-space-ad-new-isolated-2080080004.jpg',
    },
    {
      'dateTime': DateTime(2024, 1, 4, 16, 0),
      'imageUrl':
          'https://www.shutterstock.com/image-photo/beautiful-attractive-stylish-woman-yellow-260nw-1922207963.jpg',
    },
    {
      'dateTime': DateTime(2024, 1, 5, 20, 10),
      'imageUrl':
          'https://www.shutterstock.com/shutterstock/photos/1554086789/display_1500/stock-photo-close-up-portrait-of-yong-woman-casual-portrait-in-positive-view-big-smile-beautiful-model-posing-1554086789.jpg',
    },
  ];

  /// Track the selected index for the left side
  int? _selectedLeftIndex;

  /// Track the selected index for the right side
  int? _selectedRightIndex;

  @override
  void initState() {
    super.initState();

    // Force the screen into landscape mode
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);

    // Optionally set default selections if the list isn't empty
    if (_items.isNotEmpty) {
      _selectedLeftIndex = 0;
    }
    if (_items.length > 1) {
      _selectedRightIndex = 1;
    }
  }

  @override
  void dispose() {
    // (Optional) Restore orientation when leaving:
    // SystemChrome.setPreferredOrientations([
    //   DeviceOrientation.portraitUp,
    //   DeviceOrientation.portraitDown,
    //   DeviceOrientation.landscapeLeft,
    //   DeviceOrientation.landscapeRight,
    // ]);
    super.dispose();
  }

  /// Formats the date as "dd MMM yy" (e.g., "01 Jan 24").
  String _formatDate(DateTime date) {
    return DateFormat('dd MMM yy').format(date);
  }

  /// Formats the time as "hh:mm a" (e.g., "10:30 AM").
  String _formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryAppColor,
        foregroundColor: Colors.white,
        title: const Text('Compare your Images'),
      ),
      body: Row(
        children: [
          // Left list of items
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.grey[200],
              child: _buildItemList(
                items: _items,
                selectedIndex: _selectedLeftIndex,
                onItemSelected: (index) {
                  setState(() {
                    _selectedLeftIndex = index;
                  });
                },
              ),
            ),
          ),

          // Center: Show images for left & right selections
          Expanded(
            flex: 4,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSelectedItemView(_selectedLeftIndex, 'Left'),
                _buildSelectedItemView(_selectedRightIndex, 'Right'),
              ],
            ),
          ),

          // Right list of items
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.grey[200],
              child: _buildItemList(
                items: _items,
                selectedIndex: _selectedRightIndex,
                onItemSelected: (index) {
                  setState(() {
                    _selectedRightIndex = index;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds a ListView of items.
  /// Each item displays date/time on two lines.
  /// The selected item is highlighted.
  Widget _buildItemList({
    required List<Map<String, dynamic>> items,
    required int? selectedIndex,
    required ValueChanged<int> onItemSelected,
  }) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final dateTime = item['dateTime'] as DateTime;
        final isSelected = index == selectedIndex;

        return Container(
          color: isSelected ? primaryAppColor.withOpacity(0.2) : null,
          child: ListTile(
            title: Text(_formatDate(dateTime)),
            subtitle: Text(_formatTime(dateTime)),
            onTap: () => onItemSelected(index),
          ),
        );
      },
    );
  }

  /// Builds the view in the middle for the selected item:
  /// Shows date/time and the placeholder image.
  Widget _buildSelectedItemView(int? index, String sideLabel) {
    if (index == null || index < 0 || index >= _items.length) {
      return SizedBox(
        width: 150,
        height: 150,
        child: Center(child: Text('$sideLabel: No selection')),
      );
    }

    // Retrieve the map data
    final item = _items[index];
    final dateTime = item['dateTime'] as DateTime;
    final imageUrl = item['imageUrl'] as String;

    return CustomImageView(
      imagePath: imageUrl,
      width: 160,
      height: double.maxFinite,
      fit: BoxFit.cover,
    );
  }
}
