import 'package:flutter/material.dart';

class MedichartHeader extends StatelessWidget {
  const MedichartHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'My MediChart',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.65,
            color: Color(0xFF313A34),
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Here you can find your health records collection. All data is protected with us',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF647067),
            letterSpacing: -0.1,
            height: 1.625,
          ),
        ),
      ],
    );
  }
}
