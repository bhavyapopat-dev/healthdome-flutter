import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class NavigationBarWidget extends StatelessWidget {
  final Function(int) onItemTapped;
  final int selectedIndex;

  const NavigationBarWidget({
    Key? key,
    required this.onItemTapped,
    required this.selectedIndex,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      heightFactor: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(215),
          color: const Color(0xFFF6F6F6),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildNavItem('assets/svg/FirstAid.svg', 0,
                isActive: selectedIndex == 0),
            const SizedBox(width: 9),
            _buildNavItem('assets/svg/calendar-2.svg', 1,
                isActive: selectedIndex == 1),
            const SizedBox(width: 9),
            _buildNavItem('assets/svg/ForkKnife.svg', 2,
                isActive: selectedIndex == 2),
            const SizedBox(width: 9),
            _buildNavItem('assets/svg/shopping-cart.svg', 3,
                isActive: selectedIndex == 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(String imageUrl, int index, {bool isActive = false}) {
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Container(
        width: 60,
        height: 61,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(107),
          color: isActive ? const Color(0xFF0067FF) : Colors.white,
        ),
        child: Center(
          child: CustomImageView(
            imagePath: imageUrl,
            width: 25,
            fit: BoxFit.contain,
            color: isActive
                ? Colors.white
                : Colors.black, // Set color based on active state
          ),
        ),
      ),
    );
  }
}
