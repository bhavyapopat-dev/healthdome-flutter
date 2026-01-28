import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MenuBar extends StatelessWidget {
  const MenuBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // CustomImageView(
        //   imagePath: 'assets/images/default_avatar.png',
        //   width: 50,
        //   height: 50,
        //   fit: BoxFit.contain,
        // ),
        // const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'World Health News',
              style: TextStyle(
                color: primaryAppColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Helvetica',
              ),
            ),
            // SizedBox(height: 10),
            // Text(
            //   'Today, January 30th',
            //   style: TextStyle(
            //     color: Color(0xFFAAAAAA),
            //     fontSize: 11,
            //     fontFamily: 'Helvetica',
            //   ),
            // ),
          ],
        ),
        // const Spacer(),
        // Container(
        //   width: 40,
        //   height: 40,
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(20),
        //   ),
        //   child: IconButton(
        //     icon: CustomImageView(
        //         imagePath: 'assets/svg/news_search icon.svg',
        //         width: 14,
        //         height: 14),
        //     onPressed: () {},
        //   ),
        // ),
        // const SizedBox(width: 15),
        // Container(
        //   width: 40,
        //   height: 40,
        //   decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: BorderRadius.circular(20),
        //   ),
        //   child: IconButton(
        //     icon: CustomImageView(
        //         imagePath: 'assets/svg/news_notification icon.svg',
        //         width: 13,
        //         height: 15),
        //     onPressed: () {},
        //   ),
        // ),
      ],
    );
  }
}
