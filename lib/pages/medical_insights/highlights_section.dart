import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class HighlightsSection extends StatelessWidget {
  final Map<String, dynamic> highlights;

  const HighlightsSection({
    Key? key,
    required this.highlights,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var latestLabValue = highlights['latestLabValue'];
    var comparison = latestLabValue['comparison'];
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 8),
            blurRadius: 16,
            color: const Color(0xFF111A14).withOpacity(0.05),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomImageView(
                      imagePath: 'assets/svg/lab_icon_purple.svg',
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _getStatusText(latestLabValue['status']),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF313A34),
                        letterSpacing: -0.13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Your latest lab value has changed compared to your previous result.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF647067),
                    letterSpacing: -0.08,
                  ),
                ),
              ],
            ),
          ),
          ComparisonIndicators(
            oldStatus: comparison['old']['status'],
            newStatus: comparison['new']['status'],
          ),
        ],
      ),
    );
  }

  String _getStatusText(String status) {
    switch (status.toLowerCase()) {
      case 'high':
        return 'Above Range';
      case 'low':
        return 'Below Range';
      default:
        return 'In-Range';
    }
  }
}

class ComparisonIndicators extends StatelessWidget {
  final String oldStatus;
  final String newStatus;

  const ComparisonIndicators({
    Key? key,
    required this.oldStatus,
    required this.newStatus,
  }) : super(key: key);

  ResultStatus _mapStatus(String status) {
    switch (status.toLowerCase()) {
      case 'inrange':
      case 'normal':
        return ResultStatus.inRange;
      case 'low':
      case 'belowrange':
        return ResultStatus.belowRange;
      case 'high':
      case 'aboverange':
        return ResultStatus.aboveRange;
      default:
        return ResultStatus.inRange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _IndicatorBar(
          label: 'Old',
          status: _mapStatus(oldStatus),
        ),
        const SizedBox(height: 14),
        _IndicatorBar(
          label: 'New',
          status: _mapStatus(newStatus),
        ),
      ],
    );
  }
}

enum ResultStatus { inRange, belowRange, aboveRange }

class _IndicatorBar extends StatelessWidget {
  final String label;
  final ResultStatus status;

  const _IndicatorBar({
    Key? key,
    required this.label,
    required this.status,
  }) : super(key: key);

  String getStatusImagePath(ResultStatus status) {
    switch (status) {
      case ResultStatus.inRange:
        return 'assets/images/result_inrange.png';
      case ResultStatus.belowRange:
        return 'assets/images/result_less.png';
      case ResultStatus.aboveRange:
        return 'assets/images/result_more.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      child: Column(
        children: [
          Text(label),
          CustomImageView(
            imagePath: getStatusImagePath(status),
            width: 24,
            height: 24,
          )
        ],
      ),
    );
  }
}
