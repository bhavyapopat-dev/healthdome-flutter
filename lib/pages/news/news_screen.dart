import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/news/home_tab.dart';
import 'package:iwellhub/pages/news/latest_news_tab.dart';
import 'package:iwellhub/pages/news/navigation_bar.dart' as NewsNavigationBar;

class NewsHomePage extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  final Function(String) setCurrentResourceId;

  const NewsHomePage({
    Key? key,
    required this.setCurrentItem,
    required this.setCurrentResourceId,
  }) : super(key: key);

  @override
  _NewsHomePageState createState() => _NewsHomePageState();
}

class _NewsHomePageState extends State<NewsHomePage> {
  int _selectedIndex = 0;
  late final List<Widget> _pages;

  Future<void> getNewsHomeData() async {
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.newsHome),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    getNewsHomeData();

    _pages = [
      NewsHomeTab(
        setCurrentItem: widget.setCurrentItem,
        onSeeAllPressed: () => _onItemTapped(1),
        setCurrentResourceId: widget.setCurrentResourceId,
      ),
      LatestNewsTab(setCurrentItem: widget.setCurrentItem),
      // const Center(child: Text('Save Page')),
      // const Center(child: Text('Profile Page')),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            padding: const EdgeInsets.only(top: 20),
            child: _pages[_selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: NewsNavigationBar.NavigationBar(
        onTabSelected: _onItemTapped,
        selectedIndex: _selectedIndex,
      ),
    );
  }
}
