import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class DietChallenge extends StatelessWidget {
  final String daysLeft;
  final String fatValue;
  final String unit;
  final String type;
  final String challenge;
  const DietChallenge(
      {Key? key,
      required this.daysLeft,
      required this.fatValue,
      required this.unit,
      required this.type,
      required this.challenge})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(26, 9, 26, 0),
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        color: Color(0xFFDAD3FF),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 43,
                    height: 43,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(107),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: CustomImageView(
                        imagePath: 'assets/svg/user.svg',
                        width: 17,
                        height: 17,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(width: 9),
                  Text(
                    'Diet Challenge',
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                      letterSpacing: -0.54,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 9, vertical: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(107),
                  color: Color(0xFF333052),
                ),
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      letterSpacing: -0.54,
                    ),
                    children: [
                      TextSpan(
                        text: '$daysLeft ',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: 'Days Left !'),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 13),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your Body Fat',
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      letterSpacing: -0.54,
                    ),
                  ),
                  Text(
                    type,
                    style: TextStyle(
                      fontFamily: 'Raleway',
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF009063),
                      letterSpacing: -0.54,
                    ),
                  ),
                ],
              ),
              Text(
                '${fatValue}${unit}',
                style: TextStyle(
                  fontFamily: 'Raleway',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  letterSpacing: -0.54,
                ),
              ),
            ],
          ),
          SizedBox(height: 13),
          Container(
            width: double.infinity,
            height: 31,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: Color(0xFFC8BFFD),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              heightFactor: 1,
              child: FractionallySizedBox(
                widthFactor: (100 - int.parse(fatValue)) / 100,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: Color(0xFF9C89E8),
                  ),
                  child: Center(
                    child: Center(
                      child: Text(
                        challenge,
                        style: TextStyle(
                          fontFamily: 'Raleway',
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          letterSpacing: -0.54,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
