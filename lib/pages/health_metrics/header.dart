import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';

class Header extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const Header({Key? key, required this.setCurrentItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 30, left: 25, right: 25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(Icons.chevron_left),
          const SizedBox(width: 12),
          Text(
            'iWellHub Score',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.16,
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              setCurrentItem(MenuItems.vitalHistory);
            },
            child: _buildIconButton(Icons.info_outline),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF3B82F6),
      ),
      child: Icon(icon, color: Colors.white, size: 28),
    );
  }
}
