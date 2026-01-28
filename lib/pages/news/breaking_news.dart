import 'package:flutter/material.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class BreakingNews extends StatefulWidget {
  final String title;
  final String imageUrl;
  final String category;
  final String date;
  final String authorName;
  final String authorProfileImageUrl;

  const BreakingNews(
      {Key? key,
      required this.title,
      required this.imageUrl,
      required this.category,
      required this.date,
      required this.authorName,
      required this.authorProfileImageUrl})
      : super(key: key);

  @override
  State<BreakingNews> createState() => _BreakingNewsState();
}

class _BreakingNewsState extends State<BreakingNews> {
  Map<dynamic, dynamic> newsDetails = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12, top: 8),
      child: Container(
        constraints: BoxConstraints(maxWidth: 250),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CustomImageView(
                  imagePath: widget.imageUrl,
                  fit: BoxFit.cover,
                  height: 200,
                  width: double.infinity,
                ),
                Positioned(
                  left: 10,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: primaryAppColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      widget.category,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontFamily: 'Helvetica',
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                fontFamily: 'Helvetica',
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                CircleAvatar(
                  radius: 12.5,
                  backgroundImage: NetworkImage(widget.authorProfileImageUrl),
                ),
                const SizedBox(width: 7),
                Text(
                  widget.authorName,
                  style: const TextStyle(
                    color: Color(0xFFAAAAAA),
                    fontSize: 11,
                    fontFamily: 'Helvetica',
                  ),
                ),
                const SizedBox(width: 7),
                // CustomImageView(
                //     imagePath: 'assets/svg/verified_tick.svg',
                //     width: 10,
                //     height: 10),
                const Spacer(),
                Text(
                  widget.date,
                  style: TextStyle(
                    color: Color(0xFFAAAAAA),
                    fontSize: 11,
                    fontFamily: 'Helvetica',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
