import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:iwellhub/pages/dashboard_1/water_intake_widget.dart';
import 'package:iwellhub/pages/dashboard_1/heart_rate_widget.dart';
import 'package:iwellhub/pages/dashboard_1/health_score_widget.dart';
import 'package:iwellhub/pages/dashboard_1/glucose_widget.dart';
import 'package:iwellhub/pages/dashboard_1/hemoglobin_widget.dart';

class HealthPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(47),
          color: Colors.white,
        ),
        constraints: const BoxConstraints(maxWidth: 480),
        padding: const EdgeInsets.only(bottom: 22),
        child: Column(
          children: [
            _buildHeader(),
            _buildWelcomeMessage(),
            _buildMainContent(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 21, 25, 21),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomImageView(
            imagePath:
                'https://cdn.builder.io/api/v1/image/assets/TEMP/550eb9fc2914471b954ca23fbec0dbc6de34e69bf13fcfa0d12e501f486b7ee6?placeholderIfAbsent=true&apiKey=cb9e23979f154627940017d24b13229f',
            width: 60,
            fit: BoxFit.contain,
          ),
          Row(
            children: [
              _buildCircularIcon('assets/svg/search-normal.svg'),
              const SizedBox(width: 9),
              _buildNotificationIcon(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircularIcon(String imageUrl) {
    return Container(
      width: 60,
      height: 61,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(107),
        color: const Color(0xFFF6F6F6),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: imageUrl,
          width: 26,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildNotificationIcon() {
    return Container(
      width: 61,
      height: 61,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(107),
        color: const Color(0xFFF6F6F6),
      ),
      child: Center(
        child: CustomImageView(imagePath: 'assets/svg/notification.svg'),
      ),
    );
  }

  Widget _buildWelcomeMessage() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 0, 26, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Welcome, Hilbert!',
            style: TextStyle(
              fontFamily: 'Raleway',
              fontSize: 30,
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            'Watch Your Body Health',
            style: TextStyle(
              fontFamily: 'Raleway',
              fontSize: 30,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Container(
      constraints: const BoxConstraints(maxWidth: 371),
      child: Column(
        children: [
          Row(
            children: const [
              // WaterIntakeWidget(),
              SizedBox(width: 9),
              // HeartRateWidget(),
            ],
          ),
          const SizedBox(height: 9),
          // const HealthScoreWidget(),
          const SizedBox(height: 9),
          Row(
            children: const [
              // GlucoseWidget(),
              SizedBox(width: 9),
              // HemoglobinWidget(),
            ],
          ),
        ],
      ),
    );
  }
}
