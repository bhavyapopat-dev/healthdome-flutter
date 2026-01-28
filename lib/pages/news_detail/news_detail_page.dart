import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:intl/intl.dart'; // For date formatting

class CommentBox extends StatelessWidget {
  const CommentBox({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              children: [
                CustomImageView(
                  imagePath: 'assets/svg/news_notepad.svg',
                  width: 13,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      hintStyle: TextStyle(
                        color: Color(0xFFAAAAAA),
                        fontSize: 14,
                        fontFamily: 'Helvetica',
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 15),
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: primaryAppColor,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
            child: CustomImageView(
              imagePath: 'assets/svg/news_post.svg',
              width: 16,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}

class RelatedTags extends StatelessWidget {
  final List<String> tags;

  const RelatedTags({Key? key, required this.tags}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Related Tags',
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            fontFamily: 'Helvetica',
          ),
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 10,
          children: tags.map((tag) => _buildTag(tag)).toList(),
        ),
      ],
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFAAAAAA),
          fontSize: 10,
          fontFamily: 'Helvetica',
        ),
      ),
    );
  }
}

class NewsContent extends StatelessWidget {
  final String description;
  final String? readMoreUrl;

  const NewsContent({
    Key? key,
    required this.description,
    this.readMoreUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          description,
          style: const TextStyle(
            color: Color(0xFFAAAAAA),
            fontSize: 13,
            height: 1.38,
            fontFamily: 'Helvetica',
          ),
        ),
        if (readMoreUrl != null) ...[
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              // Implement navigation to read more
            },
            child: Text(
              'Read More...',
              style: TextStyle(
                color: primaryAppColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class NewsSource extends StatelessWidget {
  final String profileImage;
  final String username;
  final String displayName;

  const NewsSource({
    Key? key,
    required this.profileImage,
    required this.username,
    required this.displayName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(profileImage),
            ),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Helvetica',
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  '@$username',
                  style: const TextStyle(
                    color: Color(0xFFAAAAAA),
                    fontSize: 11,
                    fontFamily: 'Helvetica',
                  ),
                ),
              ],
            ),
          ],
        ),
        // ElevatedButton.icon(
        //   onPressed: () {},
        //   icon: const Icon(Icons.add),
        //   label: const Text('Follow'),
        //   style: ElevatedButton.styleFrom(
        //     backgroundColor: primaryAppColor,
        //     foregroundColor: Colors.white,
        //     shape: RoundedRectangleBorder(
        //       borderRadius: BorderRadius.circular(50),
        //     ),
        //     padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
        //   ),
        // ),
      ],
    );
  }
}

class TitleText extends StatelessWidget {
  final String title;

  const TitleText({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 25,
        fontWeight: FontWeight.bold,
        fontFamily: 'Helvetica',
      ),
    );
  }
}

class MetaInfo extends StatelessWidget {
  final String category;
  final String readTime;
  final DateTime publishedAt;

  const MetaInfo({
    Key? key,
    required this.category,
    required this.readTime,
    required this.publishedAt,
  }) : super(key: key);

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(publishedAt);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hr ago';
    } else {
      return '${difference.inDays} days ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$category | $readTime read | $timeAgo',
      style: const TextStyle(
        color: Color(0xFFAAAAAA),
        fontSize: 11,
        fontFamily: 'Helvetica',
      ),
    );
  }
}

class IconGroup extends StatelessWidget {
  const IconGroup({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildIconButton('assets/svg/noti_save.svg', 12),
        const SizedBox(width: 10),
        _buildIconButton('assets/svg/news_favourite.svg', 16),
        const SizedBox(width: 10),
        _buildIconButton('assets/svg/more.svg', 16),
      ],
    );
  }

  Widget _buildIconButton(String imageUrl, double iconSize) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: imageUrl,
          width: iconSize,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class MenuBar extends StatelessWidget {
  const MenuBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context); // Navigate back
      },
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: RotatedBox(
            quarterTurns: 0,
            child: CustomImageView(
              imagePath: 'assets/svg/left_chevron.svg',
              width: 20,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}

class NewsDetailsPage extends StatefulWidget {
  final String newsId;
  const NewsDetailsPage({Key? key, required this.newsId}) : super(key: key);

  @override
  State<NewsDetailsPage> createState() => _NewsDetailsPageState();
}

class _NewsDetailsPageState extends State<NewsDetailsPage> {
  Map<dynamic, dynamic> newsData = {};
  bool isLoading = false;
  String errorMessage = '';

  Future<void> getNewsData() async {
    setState(() {
      isLoading = true;
    });
    await APIClient.handleApiCall(
        context: context,
        apiCall: () =>
            APIClient.get('${APIEndpoints.newsById}/${widget.newsId}'),
        onSuccess: (responseBody) {
          setState(() {
            newsData = responseBody;
            isLoading = false;
          });
        },
        showSuccessToast: false,
        onError: (error) {
          setState(() {
            isLoading = false;
          });
        });
  }

  @override
  void initState() {
    super.initState();
    getNewsData();
  }

  // Optional: Calculate read time based on word count
  String calculateReadTime(String text) {
    int words = text.split(' ').length;
    double time = words / 200; // Assuming average reading speed of 200 wpm
    return '${time.ceil()} min';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Bar with Menu and Icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    MenuBar(),
                    IconGroup(),
                  ],
                ),
                const SizedBox(height: 20),
                // Loading Indicator or Content
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : newsData.isNotEmpty
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 25),
                              // Meta Information
                              MetaInfo(
                                category:
                                    newsData['category']['name'] ?? 'Unknown',
                                readTime: calculateReadTime(
                                    newsData['description'] ?? ''),
                                publishedAt: DateTime.parse(
                                    newsData['publishedAt'] ??
                                        DateTime.now().toString()),
                              ),
                              const SizedBox(height: 15),
                              // Title
                              TitleText(
                                title: newsData['title'] ?? 'No Title',
                              ),
                              const SizedBox(height: 20),
                              // Author Information
                              NewsSource(
                                profileImage: newsData['author']
                                        ['profileImage'] ??
                                    'https://via.placeholder.com/150',
                                username:
                                    newsData['author']['username'] ?? 'unknown',
                                displayName:
                                    '${newsData['author']['firstName'] ?? ''} ${newsData['author']['lastName'] ?? ''}',
                              ),
                              const SizedBox(height: 20),
                              // News Image
                              newsData['imageUrl'] != null
                                  ? CustomImageView(
                                      imagePath: newsData['imageUrl'],
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    )
                                  : Container(),
                              const SizedBox(height: 20),
                              // Description
                              NewsContent(
                                description: newsData['description'] ?? '',
                                // Optionally, add a readMoreUrl if available
                              ),
                              const SizedBox(height: 20),
                              // Related Tags
                              RelatedTags(
                                tags: List<String>.from(newsData['tags'] ?? []),
                              ),
                              const SizedBox(height: 15),
                              // Comment Box
                              const CommentBox(),
                              const SizedBox(height: 20),
                            ],
                          )
                        : Center(
                            child: Text(
                              errorMessage.isNotEmpty
                                  ? errorMessage
                                  : 'No data available.',
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 16,
                              ),
                            ),
                          ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
