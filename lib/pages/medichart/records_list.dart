import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'record_item.dart';

class RecordsList extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const RecordsList({Key? key, required this.setCurrentItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Health Records',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF313A34),
              ),
            ),
            GestureDetector(
              onTap: () {
                setCurrentItem(MenuItems.storage);
              },
              child: const Text(
                'See All',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: primaryAppColor,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const RecordItem(
          icon: 'assets/svg/medichart all.svg',
          title: 'All Records',
          count: '50+',
        ),
        const RecordItem(
          icon: 'assets/svg/medichart allergies.svg',
          title: 'Allergies',
          count: '31+',
        ),
        const RecordItem(
          icon: 'assets/svg/medichart vitals.svg',
          title: 'Clinical Vitals',
          count: '8+',
        ),
        const RecordItem(
          icon: 'assets/svg/medichart conditions.svg',
          title: 'Conditions',
          count: '2+',
        ),
        const RecordItem(
          icon: 'assets/svg/medichart medications.svg',
          title: 'Medications',
          count: '12+',
        ),
        const RecordItem(
          icon: 'assets/svg/medichart appointments.svg',
          title: 'Appointments',
          count: '999+',
        ),
      ],
    );
  }
}
