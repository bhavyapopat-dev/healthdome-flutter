import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AsklepiosScore extends StatelessWidget {
  final double score;
  final String message;
  final List<dynamic> suggestions;
  const AsklepiosScore(
      {super.key,
      required this.score,
      required this.message,
      required this.suggestions});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/svg/Logomark.svg',
                  width: 64, height: 64),
              const SizedBox(width: 12),
              Text(
                '$score',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 72,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.44,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.16,
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color(0xFF1D4ED8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lightbulb_outline, color: Colors.white, size: 16),
                const SizedBox(width: 6),
                Text(
                  '${suggestions.length} AI Suggestions',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.02,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
