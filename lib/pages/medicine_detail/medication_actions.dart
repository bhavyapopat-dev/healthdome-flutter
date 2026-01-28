import 'package:flutter/material.dart';

class MedicationActions extends StatelessWidget {
  const MedicationActions({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Take Medication'),
                SizedBox(width: 8),
                Icon(Icons.check_circle_outline),
              ],
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF1E64FA),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 16),
              textStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Refill Medication'),
                SizedBox(width: 8),
                Icon(Icons.add_circle_outline),
              ],
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF1F2937),
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 16),
              textStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          SizedBox(
            height: 95,
          )
        ],
      ),
    );
  }
}
