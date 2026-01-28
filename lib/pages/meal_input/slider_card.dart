import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class SliderCard extends StatefulWidget {
  const SliderCard({Key? key}) : super(key: key);

  @override
  _SliderCardState createState() => _SliderCardState();
}

class _SliderCardState extends State<SliderCard> {
  double _currentValue = 100;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4F120),
                        borderRadius: BorderRadius.circular(500),
                      ),
                      child: Center(
                        child: CustomImageView(
                          imagePath: 'assets/svg/leaf.svg',
                          width: 16,
                          height: 16,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Total carbohydrates',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'General Sans',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFD4F120),
                  borderRadius: BorderRadius.circular(500),
                ),
                child: Center(
                  child: CustomImageView(
                    imagePath: 'assets/svg/Save.svg',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 24),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F6F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total carbohydrates',
                        style: TextStyle(
                          color: const Color(0xFF7D7C81),
                          fontSize: 13,
                          letterSpacing: -0.13,
                          fontFamily: 'General Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${_currentValue.toInt()}g',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'General Sans',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: const Color(0xFFD4F120),
                    inactiveTrackColor: Colors.grey[300],
                    thumbColor: Colors.white,
                    overlayColor: const Color(0x29D4F120),
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 12),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 24),
                  ),
                  child: Slider(
                    value: _currentValue,
                    min: 0,
                    max: 1000,
                    onChanged: (value) {
                      setState(() {
                        _currentValue = value;
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '0g',
                        style: TextStyle(
                          color: Color(0xFF737B98),
                          fontSize: 11,
                          fontFamily: 'General Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '1000g',
                        style: TextStyle(
                          color: Color(0xFF737B98),
                          fontSize: 11,
                          fontFamily: 'General Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
