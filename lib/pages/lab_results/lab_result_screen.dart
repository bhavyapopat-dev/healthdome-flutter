import 'package:flutter/material.dart';
import 'package:iwellhub/pages/lab_results/lab_result_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:intl/intl.dart'; // For date formatting

class SubNav extends StatefulWidget {
  @override
  _SubNavState createState() => _SubNavState();
}

class _SubNavState extends State<SubNav> {
  DateTime selectedDate = DateTime.now(); // Default date is set to current date

  @override
  Widget build(BuildContext context) {
    // Format the selected date to show only the month and year
    String formattedDate = DateFormat.yMMM().format(selectedDate);

    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Past 12 months',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.13,
              color: const Color(0xFF313A34),
              fontFamily: 'Nunito',
            ),
          ),
        ],
      ),
    );
  }
}

class FilterTags extends StatelessWidget {
  final List<String> tags = ['All', 'Lung', 'Heart', 'Gut', 'Muscle', 'Liver'];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tags.map((tag) => _buildTag(tag)).toList(),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF647067),
            letterSpacing: -0.08,
            fontFamily: 'Nunito',
          ),
        ),
      ),
    );
  }
}

class TopNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFFE3E4E3),
            ),
            child: Center(
              child: CustomImageView(
                imagePath: 'assets/svg/left_chevron.svg',
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LabResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopNav(),
                const SizedBox(height: 18),
                Text(
                  textAlign: TextAlign.left,
                  'Lab Results',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.45,
                    color: const Color(0xFF313A34),
                    fontFamily: 'Nunito',
                  ),
                ),
                const SizedBox(height: 24),
                SubNav(),
                const SizedBox(height: 12),
                const LabResultCard(
                  title: 'eGFR - Low Range',
                  date: 'September 2026',
                  value: '4.2',
                  unit: 'mL/min',
                  status: ResultStatus.inRange,
                ),
                const SizedBox(height: 12),
                const LabResultCard(
                  title: 'Creatinine',
                  date: 'August 2026',
                  value: '0.64',
                  unit: 'mg/dL',
                  status: ResultStatus.belowRange,
                ),
                const SizedBox(height: 12),
                const LabResultCard(
                  title: 'eGFR - High Range',
                  date: 'July 2026',
                  value: '>60',
                  unit: 'mL/min',
                  status: ResultStatus.aboveRange,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
