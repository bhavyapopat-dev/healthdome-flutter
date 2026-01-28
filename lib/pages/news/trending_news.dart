import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class TrendingNews extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  final Function(String) setCurrentResourceId;
  final List<dynamic> newsData;

  const TrendingNews(
      {Key? key,
      required this.setCurrentItem,
      required this.newsData,
      required this.setCurrentResourceId})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Trending News',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Helvetica',
              ),
            ),
            Text(
              'See All',
              style: TextStyle(
                color: primaryAppColor,
                fontSize: 13,
                fontFamily: 'Helvetica',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ...newsData.map((news) {
          return GestureDetector(
            onTap: () async {
              await setCurrentResourceId(news['_id'] ?? "");
              setCurrentItem(MenuItems.newsDetail);
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage:
                                NetworkImage(news['author']['profileImage']),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${news['author']['firstName']} ${news['author']['lastName']}',
                                    style: TextStyle(
                                      color: Color(0xFFAAAAAA),
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Helvetica',
                                    ),
                                  ),
                                  // const SizedBox(width: 10),
                                  // CustomImageView(
                                  //     imagePath: 'assets/svg/verified_tick.svg',
                                  //     width: 12,
                                  //     height: 12),
                                ],
                              ),
                              const SizedBox(height: 7),
                              Text(
                                news['date'],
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
                      // Stack(
                      //   children: [
                      //     ElevatedButton(
                      //       onPressed: () {},
                      //       style: ElevatedButton.styleFrom(
                      //         backgroundColor: primaryAppColor,
                      //         shape: RoundedRectangleBorder(
                      //           borderRadius: BorderRadius.circular(30),
                      //         ),
                      //         minimumSize: const Size(60, 30),
                      //       ),
                      //       child: const Text(
                      //         'Follow',
                      //         style: TextStyle(
                      //           color: Colors.white,
                      //           fontSize: 10,
                      //           fontFamily: 'Helvetica',
                      //         ),
                      //       ),
                      //     ),
                      //     Positioned(
                      //       right: 0,
                      //       bottom: 7,
                      //       child: CustomImageView(
                      //           imagePath:
                      //               'https://cdn.builder.io/api/v1/image/assets/TEMP/32d5c5a26c496176ce069bf4a28648079e8637d7c83c1a38b30daaca91751ff9?placeholderIfAbsent=true&apiKey=6006fa967efd420d89dfa62f94ea6f54',
                      //           width: 3,
                      //           height: 15),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Text(
                    news['title'],
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Helvetica',
                    ),
                  ),
                  const SizedBox(height: 15),
                  Stack(
                    children: [
                      CustomImageView(
                        imagePath: news['imageUrl'],
                        fit: BoxFit.cover,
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
                            news['category'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontFamily: 'Helvetica',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        })
      ],
    );
  }
}
