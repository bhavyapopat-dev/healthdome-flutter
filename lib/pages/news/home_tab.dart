import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:marquee/marquee.dart';
import 'package:iwellhub/pages/news/menu_bar.dart' as NewsMenuBar;
import 'package:iwellhub/pages/news/breaking_news.dart';
import 'package:iwellhub/pages/news/trending_news.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/utils/constants.dart';

class NewsHomeTab extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  final Function(String) setCurrentResourceId;
  final VoidCallback onSeeAllPressed;

  const NewsHomeTab({
    Key? key,
    required this.setCurrentItem,
    required this.onSeeAllPressed,
    required this.setCurrentResourceId,
  }) : super(key: key);

  @override
  _NewsHomeTabState createState() => _NewsHomeTabState();
}

class _NewsHomeTabState extends State<NewsHomeTab> {
  Map<dynamic, dynamic> data = {};

  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getNewsHomeData();
  }

  Future<void> getNewsHomeData() async {
    setState(() {
      isLoading = true;
    });
    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.get(APIEndpoints.newsHome),
        onSuccess: (responseBody) {
          setState(() {
            data = responseBody;
            isLoading = false;
          });
        },
        onError: (error) {
          setState(() {
            isLoading = true;
          });
        },
        showSuccessToast: false);
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child: SizedBox(
                height: MediaQuery.sizeOf(context).height - 100,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [CircularProgressIndicator()],
                )),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Menu bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NewsMenuBar.MenuBar(),
                    const SizedBox(height: 25),

                    // Marquee
                    Container(
                      height: 32,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: const BoxDecoration(
                        color: primaryAppColor,
                      ),
                      child: Marquee(
                        text: data['currentHeadline'] ?? " ",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Breaking News label + "See All"
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Breaking News',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Helvetica',
                          ),
                        ),
                        GestureDetector(
                          onTap: widget.onSeeAllPressed,
                          child: const Text(
                            'See All',
                            style: TextStyle(
                              color: primaryAppColor,
                              fontSize: 13,
                              fontFamily: 'Helvetica',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Horizontal scroll of Breaking News
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ...data['breakingNews'].map((news) {
                            return GestureDetector(
                              onTap: () async {
                                await widget
                                    .setCurrentResourceId(news['_id'] ?? "");
                                widget.setCurrentItem(MenuItems.newsDetail);
                              },
                              child: BreakingNews(
                                authorName:
                                    '${news['author']['firstName']} ${news['author']['lastName']}',
                                authorProfileImageUrl: news['author']
                                    ['profileImage'],
                                category: news['category'],
                                date: news['date'],
                                imageUrl: news['imageUrl'],
                                title: news['title'],
                              ),
                            );
                          })
                        ],
                      ),
                    ),
                    const SizedBox(height: 29),

                    // Trending News
                    TrendingNews(
                      setCurrentItem: widget.setCurrentItem,
                      setCurrentResourceId: widget.setCurrentResourceId,
                      newsData: data['trendingNews'],
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}
