import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class NutrientInputCard extends StatelessWidget {
  final String title;
  final String unit;
  final String icon;
  final TextEditingController controller;
  final bool isNumber;

  const NutrientInputCard({
    Key? key,
    required this.title,
    required this.unit,
    required this.icon,
    required this.controller,
    this.isNumber = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Row
          Row(
            children: [
              CustomImageView(
                imagePath: icon,
                width: 38,
                height: 38,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'General Sans',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // TextField Container
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFF7F6F9)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                // Editable Text Field
                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType:
                        isNumber ? TextInputType.number : TextInputType.text,
                    // If you strictly want digits, use:
                    // inputFormatters: isNumber
                    //     ? [FilteringTextInputFormatter.digitsOnly]
                    //     : [],
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: TextStyle(
                      fontSize: unit.isEmpty ? 19 : 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.54,
                      fontFamily: 'General Sans',
                    ),
                  ),
                ),
                // Unit text (g, etc.)
                if (unit.isNotEmpty) ...[
                  const SizedBox(width: 4),
                  Text(
                    unit,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF7D7C81),
                      fontFamily: 'General Sans',
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
