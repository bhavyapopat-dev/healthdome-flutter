import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart'; // Your API client
import 'package:iwellhub/api/api_endpoints.dart'; // Your API endpoints
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// **NewsCard Widget**
class NewsCard extends StatelessWidget {
  final String tag;
  final String title;
  final String imageUrl;
  final String daysAgo;
  final String readTime;

  const NewsCard({
    Key? key,
    required this.tag,
    required this.title,
    required this.imageUrl,
    required this.daysAgo,
    required this.readTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Row(
        children: [
          // Left Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 17, vertical: 9),
                  decoration: BoxDecoration(
                    color: primaryAppColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(
                      fontSize: 10,
                      color: primaryAppColor,
                      fontFamily: 'Helvetica',
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // Title
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Helvetica',
                  ),
                ),
                const SizedBox(height: 22),
                // Days Ago & Read Time
                Row(
                  children: [
                    CustomImageView(
                      imagePath: "assets/svg/news_clock.svg",
                      width: 10,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      '$daysAgo day${daysAgo == '1' ? '' : 's'} ago',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFAAAAAA),
                        fontFamily: 'Helvetica',
                      ),
                    ),
                    const SizedBox(width: 15),
                    CustomImageView(
                      imagePath: "assets/svg/news_notepad.svg",
                      width: 9,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      '$readTime min read',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFAAAAAA),
                        fontFamily: 'Helvetica',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 28),
          // Right Section - Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                );
              },
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  width: 100,
                  height: 100,
                  alignment: Alignment.center,
                  child: const CircularProgressIndicator(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// **TagList Widget**
class TagList extends StatefulWidget {
  final Function(String) onTagSelected; // Callback to notify selected tag

  const TagList({Key? key, required this.onTagSelected}) : super(key: key);

  @override
  State<TagList> createState() => _TagListState();
}

class _TagListState extends State<TagList> {
  // List of tags, each tag is a Map with 'name' and 'id'
  List<Map<String, String>> tags = [
    {'name': 'All', 'id': 'all'},
  ];

  String selectedTagId = 'all';
  bool isLoading = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchTags();
  }

  Future<void> fetchTags() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.newsByCategory),
      onSuccess: (responseBody) {
        List<dynamic> fetchedTags = responseBody['data'];

        // Extract 'name' and '_id' from each tag and add to the list
        List<Map<String, String>> fetchedTagList = fetchedTags
            .map<Map<String, String>>((tag) => {
                  'name': tag['name'],
                  'id': tag['_id'],
                })
            .toList();

        setState(() {
          tags.addAll(fetchedTagList);
          isLoading = false;
        });
      },
      showSuccessToast: false,
      onError: (error) {
        setState(() {
          errorMessage = 'Failed to load tags';
          isLoading = false;
        });
      },
    );
  }

  void selectTag(String id) {
    setState(() {
      selectedTagId = id;
    });
    widget.onTagSelected(id); // Notify parent about the selected tag
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage.isNotEmpty) {
      return Center(child: Text(errorMessage));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tags.map((tag) {
          final isSelected = tag['id'] == selectedTagId;
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                selectTag(tag['id']!);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
                decoration: BoxDecoration(
                  color: isSelected ? primaryAppColor : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: isSelected ? primaryAppColor : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  tag['name']!,
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFFAAAAAA),
                    fontSize: 10,
                    fontFamily: 'Helvetica',
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// **NewsSection Widget**
class NewsSection extends StatelessWidget {
  final List<dynamic> newsData; // List of news items
  final Function(MenuItem) setCurrentItem;

  const NewsSection({
    Key? key,
    required this.newsData,
    required this.setCurrentItem,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (newsData.isEmpty) {
      return const Center(child: Text('No news available.'));
    }

    return Column(
      children: newsData.map((news) {
        return GestureDetector(
          onTap: () {
            setCurrentItem(MenuItems.newsDetail);
            // You can pass additional data if needed
          },
          child: NewsCard(
            tag: news['category']?['name'] ?? 'Unknown',
            title: news['title'] ?? 'No Title',
            imageUrl: news['imageUrl'] ??
                'https://via.placeholder.com/100', // Placeholder image
            daysAgo: news['daysAgo']?.toString() ?? '0',
            readTime: news['readTime']?.toString() ?? '0',
          ),
        );
      }).toList(),
    );
  }
}

/// **SearchBar Widget** - with controller & filter callback
class SearchBar extends StatelessWidget {
  final TextEditingController searchController;
  final VoidCallback onFilterTap;

  const SearchBar({
    Key? key,
    required this.searchController,
    required this.onFilterTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 20),
          CustomImageView(
            imagePath: 'assets/svg/news_search icon.svg',
            width: 15,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: TextField(
              controller: searchController,
              decoration: const InputDecoration(
                hintText: 'Search article...',
                hintStyle: TextStyle(
                  color: Color(0xFFAAAAAA),
                  fontSize: 14,
                  fontFamily: 'Helvetica',
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          InkWell(
            onTap: onFilterTap,
            child: Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: primaryAppColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: CustomImageView(
                  imagePath: 'assets/svg/news_filter.svg',
                  width: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/// **MenuBar Widget** (optional if you need it on your screen)
class MenuBar extends StatelessWidget {
  const MenuBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomImageView(
                imagePath: 'assets/svg/news_menu_icon.svg',
                width: 24,
                color: const Color(0xFFAAAAAA),
              ),
            ],
          ),
        ),
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Center(
            child: CustomImageView(
              imagePath: 'assets/svg/news_notification icon.svg',
              width: 13,
            ),
          ),
        ),
      ],
    );
  }
}

/// **LatestNewsTab Widget**
class LatestNewsTab extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;

  const LatestNewsTab({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  State<LatestNewsTab> createState() => _LatestNewsTabState();
}

class _LatestNewsTabState extends State<LatestNewsTab> {
  // For storing user name
  String userName = "";

  // For storing all fetched news
  List<dynamic> newsData = [];

  // For controlling search input
  final TextEditingController searchController = TextEditingController();

  // To keep track of selected tag
  String selectedTagId = 'all';

  bool isNewsLoading = false;
  String newsErrorMessage = '';

  @override
  void initState() {
    super.initState();
    getUserName();
    fetchNews(selectedTagId); // Fetch all news by default
  }

  /// Fetch the user's first name from SharedPreferences
  Future<void> getUserName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var user = jsonDecode(prefs.getString('user') ?? "{}");
    setState(() {
      userName = user['firstName'] ?? 'User';
    });
  }

  // Callback when a tag is selected
  void handleTagSelection(String tagId) {
    setState(() {
      selectedTagId = tagId;
    });

    // If the search box is NOT empty, do a search with the new tag.
    // Otherwise, fetch by tag.
    if (searchController.text.trim().isNotEmpty) {
      searchNews();
    } else {
      fetchNews(tagId);
    }
  }

  /// Fetch news by tag ID (GET request)
  Future<void> fetchNews(String tagId) async {
    setState(() {
      isNewsLoading = true;
      newsErrorMessage = '';
    });

    String endpoint;
    if (tagId == 'all') {
      endpoint = APIEndpoints.newsById;
    } else {
      endpoint = '${APIEndpoints.newsByCategory}/$tagId';
    }

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(endpoint),
      onSuccess: (responseBody) {
        List<dynamic> fetchedNews = responseBody['data'] ?? [];
        setState(() {
          newsData = fetchedNews;
          isNewsLoading = false;
        });
      },
      showSuccessToast: false,
      onError: (error) {
        setState(() {
          newsErrorMessage = 'Failed to load news';
          isNewsLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error)),
        );
      },
    );
  }

  /// Search news (POST) with query and category (if not 'all')
  Future<void> searchNews() async {
    final query = searchController.text.trim();

    setState(() {
      isNewsLoading = true;
      newsErrorMessage = '';
    });

    // Prepare payload
    Map<String, dynamic> payload = {
      "query": query,
    };
    // Only send category if it's not 'all'
    if (selectedTagId != 'all') {
      payload["category"] = selectedTagId;
    }

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(
        APIEndpoints.newsSearch,
        payload,
      ),
      onSuccess: (responseBody) {
        List<dynamic> fetchedNews = responseBody['data'] ?? [];
        setState(() {
          newsData = fetchedNews;
          isNewsLoading = false;
        });
      },
      showSuccessToast: false,
      onError: (error) {
        setState(() {
          newsErrorMessage = 'Failed to load news';
          isNewsLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error)),
        );
      },
    );
  }

  /// Handle filter button tap from SearchBar
  void onFilterButtonTap() {
    // If search box is empty, just fetch normally.
    // Otherwise, do the search with the selected tag.
    if (searchController.text.trim().isEmpty) {
      fetchNews(selectedTagId);
    } else {
      searchNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(19, 0, 19, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // (Optional) Uncomment if you want the top icons
          // const MenuBar(),
          const SizedBox(height: 16),
          Text(
            'Welcome back, $userName! 👋',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'Helvetica',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          const Text(
            'Discover a world of news that matters to you',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFFAAAAAA),
              fontFamily: 'Helvetica',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          // Search Bar
          SearchBar(
            searchController: searchController,
            onFilterTap: onFilterButtonTap, // Trigger the logic above
          ),
          const SizedBox(height: 15),
          // Tag Selector
          TagList(
            onTagSelected: handleTagSelection,
          ),
          const SizedBox(height: 30),
          // Display the news list
          isNewsLoading
              ? const Center(child: CircularProgressIndicator())
              : newsErrorMessage.isNotEmpty
                  ? Center(child: Text(newsErrorMessage))
                  : NewsSection(
                      newsData: newsData,
                      setCurrentItem: widget.setCurrentItem,
                    ),
        ],
      ),
    );
  }
}
