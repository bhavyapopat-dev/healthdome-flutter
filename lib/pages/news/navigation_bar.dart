import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class NavigationBar extends StatelessWidget {
  final Function(int) onTabSelected; // Callback for notifying selected tab
  final int selectedIndex; // Index of the currently selected tab

  const NavigationBar({
    Key? key,
    required this.onTabSelected,
    required this.selectedIndex,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(49, 15, 49, 15),
      color: const Color(0xFFF8F8F8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem('Home', 'assets/svg/noti_home.svg', 0),
          _buildNavItem('Discover', 'assets/svg/noti_discover.svg', 1),
          // _buildNavItem('Save', 'assets/svg/noti_save.svg', 2),
          // _buildNavItem('Profile', 'assets/svg/noti_profile.svg', 3),
        ],
      ),
    );
  }

  // Builds each navigation item and handles selection state
  Widget _buildNavItem(String label, String iconUrl, int index) {
    bool isActive = index == selectedIndex; // Determine if the tab is active
    return GestureDetector(
      onTap: () => onTabSelected(index), // Trigger callback on tap
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomImageView(
            imagePath: iconUrl,
            width: 18,
            height: 18,
            color: isActive ? primaryAppColor : const Color(0xFFAAAAAA),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              color: isActive ? primaryAppColor : const Color(0xFFAAAAAA),
              fontSize: 14,
              fontFamily: 'Helvetica',
            ),
          ),
        ],
      ),
    );
  }
}
