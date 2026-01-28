import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';
import 'source_item.dart';

class SourcesSection extends StatelessWidget {
  const SourcesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Sources',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF313A34),
              ),
            ),
            Text(
              'See All',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: primaryAppColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const SourceItem(
          initials: 'PM',
          title: 'Penstate Medical Center',
          subtitle: 'My Patient Portal',
        ),
        const SizedBox(height: 12),
        const SourceItem(
          initials: 'OS',
          title: 'USM Medicine Clinic',
          subtitle: 'HealthPortal Pro',
        ),
      ],
    );
  }
}
